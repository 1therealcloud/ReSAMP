#pragma once

#include <QString>

// QSettings based replacement for the Win32 registry access.  On Windows the
// same HKEY_CURRENT_USER\Software\SAMP key is used so existing installations
// keep their settings; on Linux an INI file is used instead.
namespace settings {

QString value(const QString& key, const QString& defaultValue = QString());
bool boolValue(const QString& key, bool defaultValue = false);
void setValue(const QString& key, const QString& value);
void setBool(const QString& key, bool value);

} // namespace settings
