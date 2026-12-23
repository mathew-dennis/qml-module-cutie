#include "plugin.h"
#include "backgroundblur.h"

#include <QColor>
#include <QGuiApplication>
#include <QIcon>
#include <QPalette>

static void applyAtmosphereToPalette(AtmosphereModel *atm)
{
	if (!atm || !qGuiApp)
		return;

	QPalette pal = qGuiApp->palette();

	const QColor primary(atm->primaryColor());
	const QColor primaryAlpha(atm->primaryAlphaColor());
	const QColor secondary(atm->secondaryColor());
	const QColor secondaryAlpha(atm->secondaryAlphaColor());
	const QColor accent(atm->accentColor());
	const QColor text(atm->textColor());

	if (primaryAlpha.isValid())
		pal.setColor(QPalette::Window, primaryAlpha);
	else if (primary.isValid())
		pal.setColor(QPalette::Window, primary);

	if (secondaryAlpha.isValid())
		pal.setColor(QPalette::Base, secondaryAlpha);
	else if (secondary.isValid())
		pal.setColor(QPalette::Base, secondary);

	if (primaryAlpha.isValid())
		pal.setColor(QPalette::AlternateBase, primaryAlpha);

	if (primary.isValid())
		pal.setColor(QPalette::Button, primary);

	if (secondary.isValid()) {
		QColor midlight = secondary;
		midlight.setAlpha(180);
		pal.setColor(QPalette::Midlight, midlight);
	}

	if (text.isValid()) {
		pal.setColor(QPalette::WindowText, text);
		pal.setColor(QPalette::Text, text);
		pal.setColor(QPalette::ButtonText, text);
		pal.setColor(QPalette::HighlightedText, text);

		QColor placeholder = text;
		placeholder.setAlpha(155);
		pal.setColor(QPalette::PlaceholderText, placeholder);

		QColor border = text;
		border.setAlpha(38);
		pal.setColor(QPalette::Mid, border);

		QColor borderStrong = text;
		borderStrong.setAlpha(76);
		pal.setColor(QPalette::Dark, borderStrong);
	}

	if (accent.isValid()) {
		pal.setColor(QPalette::Highlight, accent);
		pal.setColor(QPalette::Link, accent);
#if QT_VERSION >= QT_VERSION_CHECK(6, 6, 0)
		pal.setColor(QPalette::Accent, accent);
#endif
	}

	qGuiApp->setPalette(pal);
}

void CutiePlugin::registerTypes(const char *uri)
{
	qmlRegisterSingletonType<AtmosphereModel>(uri, 1, 0, "Atmosphere",
						  &AtmosphereModel::provider);
	qmlRegisterType<BackgroundBlur>(uri, 1, 0, "BackgroundBlur");
}

void CutiePlugin::initializeEngine(QQmlEngine *engine, const char *uri)
{
	Q_UNUSED(uri);
	// Ensure CutieWindow gets an RGBA surface even if it starts opaque
	// before Wayland blur capabilities arrive.
	QQuickWindow::setDefaultAlphaBuffer(true);

	const QString desktop = qEnvironmentVariable("XDG_CURRENT_DESKTOP");
	if (desktop.contains(QStringLiteral("GNOME"), Qt::CaseInsensitive) ||
	    desktop.contains(QStringLiteral("KDE"), Qt::CaseInsensitive))
		QIcon::setThemeName(qEnvironmentVariable("CUTIE_ICON_THEME",
							 QIcon::themeName()));
	else
		QIcon::setThemeName(
			qEnvironmentVariable("CUTIE_ICON_THEME", "cutie"));

	engine->addImageProvider("icon", &iconProvider);

	// Publish the active Atmosphere colors to the standard Qt application
	// palette so any Qt app using the Cutie style picks them up automatically.
	auto *atm = new AtmosphereModel(engine);
	auto sync = [atm]() { applyAtmosphereToPalette(atm); };
	QObject::connect(atm, &AtmosphereModel::pathChanged, engine, sync);
	QObject::connect(atm, &AtmosphereModel::variantChanged, engine, sync);
	QObject::connect(atm, &AtmosphereModel::primaryColorChanged, engine, sync);
	QObject::connect(atm, &AtmosphereModel::primaryAlphaColorChanged, engine, sync);
	QObject::connect(atm, &AtmosphereModel::secondaryColorChanged, engine, sync);
	QObject::connect(atm, &AtmosphereModel::secondaryAlphaColorChanged, engine, sync);
	QObject::connect(atm, &AtmosphereModel::accentColorChanged, engine, sync);
	QObject::connect(atm, &AtmosphereModel::textColorChanged, engine, sync);
	sync();
}
