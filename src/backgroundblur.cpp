#include "backgroundblur.h"

#include <QEvent>
#include <QGuiApplication>
#include <QMargins>
#include <QPlatformSurfaceEvent>
#include <qpa/qplatformnativeinterface.h>
#include <wayland-client.h>

BackgroundBlur::BackgroundBlur()
	: QWaylandClientExtensionTemplate<BackgroundBlur>(1)
{
	connect(this, &QWaylandClientExtension::activeChanged, this, [this]() {
		if (!isActive())
			m_capabilities = 0;
		sync();
	});
}

BackgroundBlur::~BackgroundBlur()
{
	if (m_window)
		m_window->removeEventFilter(this);
	clearEffect();
	if (isInitialized())
		destroy();
}

void BackgroundBlur::setWindow(QWindow *window)
{
	if (m_window == window)
		return;
	if (m_window) {
		m_window->removeEventFilter(this);
		clearEffect();
	}
	m_window = window;
	if (m_window)
		m_window->installEventFilter(this);
	emit windowChanged();
	sync();
}

void BackgroundBlur::setEnabled(bool enabled)
{
	if (m_enabled == enabled)
		return;
	m_enabled = enabled;
	emit enabledChanged();
	sync();
}

void BackgroundBlur::ext_background_effect_manager_v1_capabilities(
	uint32_t flags)
{
	m_capabilities = flags;
	sync();
}

bool BackgroundBlur::eventFilter(QObject *watched, QEvent *event)
{
	if (watched == m_window) {
		if (event->type() == QEvent::PlatformSurface) {
			auto *e = static_cast<QPlatformSurfaceEvent *>(event);
			if (e->surfaceEventType() ==
			    QPlatformSurfaceEvent::SurfaceAboutToBeDestroyed)
				clearEffect();
			else
				sync();
		} else if (event->type() == QEvent::Expose ||
			   event->type() == QEvent::Resize) {
			sync();
		}
	}
	return QObject::eventFilter(watched, event);
}

void BackgroundBlur::clearEffect()
{
	if (m_effect) {
		ext_background_effect_surface_v1_destroy(m_effect);
		m_effect = nullptr;
	}
	m_surface = nullptr;
	m_blurRect = QRect();
}

void BackgroundBlur::sync()
{
	const bool blurred =
		m_enabled && isActive() && (m_capabilities & capability_blur);
	if (m_blurred != blurred) {
		m_blurred = blurred;
		emit blurredChanged();
	}

	if (!m_window || !m_window->handle() || !m_blurred) {
		const bool hadEffect = m_effect != nullptr;
		clearEffect();
		if (hadEffect && m_window && m_window->isExposed())
			m_window->requestUpdate();
		return;
	}

	QPlatformNativeInterface *native =
		QGuiApplication::platformNativeInterface();
	if (!native)
		return;

	auto *surface = static_cast<struct ::wl_surface *>(
		native->nativeResourceForWindow("surface", m_window));
	auto *compositor = static_cast<struct ::wl_compositor *>(
		native->nativeResourceForIntegration("compositor"));
	if (!surface || !compositor) {
		clearEffect();
		return;
	}

	const QMargins m = m_window->frameMargins();
	const QRect blurRect(m.left(), m.top(), m_window->width(),
			     m_window->height());

	if (m_surface == surface && m_effect && m_blurRect == blurRect)
		return;

	if (m_surface != surface || !m_effect) {
		clearEffect();
		m_surface = surface;
		m_effect = get_background_effect(surface);
	}

	m_blurRect = blurRect;

	struct ::wl_region *region = wl_compositor_create_region(compositor);
	if (!blurRect.isEmpty())
		wl_region_add(region, blurRect.x(), blurRect.y(),
			      blurRect.width(), blurRect.height());
	ext_background_effect_surface_v1_set_blur_region(m_effect, region);
	wl_region_destroy(region);

	m_window->requestUpdate();
}
