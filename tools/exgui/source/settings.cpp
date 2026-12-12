#include "settings.h"

#include <QSettings>

namespace settings {

namespace {

QSettings& store()
{
#ifdef Q_OS_WIN
    static QSettings instance(QStringLiteral("HKEY_CURRENT_USER\\Software\\SAMP"), QSettings::NativeFormat);
#else
    static QSettings instance(QSettings::IniFormat, QSettings::UserScope,
                              QStringLiteral("SAMP"), QStringLiteral("samp"));
#endif
    return instance;
}

} // namespace

QString value(const QString& key, const QString& defaultValue)
{
    return store().value(key, defaultValue).toString();
}

bool boolValue(const QString& key, bool defaultValue)
{
    return store().value(key, defaultValue).toBool();
}

void setValue(const QString& key, const QString& value)
{
    store().setValue(key, value);
}

void setBool(const QString& key, bool value)
{
    store().setValue(key, value);
}

} // namespace settings
