#pragma once

#include <QIcon>
#include <QPixmap>
#include <QString>
#include <QStringList>

#include "launcher.h"

class QWidget;

namespace util {

// Original menu/toolbar icon order, used instead of the Win32 resource ids.
enum IconIndex {
    IcSettings,
    IcCopyInfo,
    IcMasterUpdate,
    IcAbout,
    IcHelp,
    IcPadlock,
    IcConnect,
    IcRefresh,
    IcAddServer,
    IcDeleteServer,
    IcProperties,
    IcExport,
    IcImport,
    IcExit,
    IcWebsite,
    IcConsole,
    IcCount
};

QString addrPort(const ServerInfo& server);
QString queryKey(const ServerInfo& server);

QString extractFilePath(const QString& path);
bool fileExists(const QString& path);
QString decodeBytes(const QByteArray& raw);

// SA-MP user files (favorites and model cache).  Kept in the same place as the
// Windows client so an existing USERDATA.DAT can be reused on Linux.
QString userFilesPath();
QString userDataPath();
void ensureUserFilesFolders();

// Only one launcher instance may run at a time.
bool acquireSingleInstance();

QString resolveHost(const QString& host);
QString detectGameExecutable();
QString pickGameExecutable(const QString& directory);
bool launchGame(const QString& executable, const QString& ip, int port,
                const QString& nickname, const QString& password, bool windowed,
                QString* error);

QIcon icon(int index);
QIcon appIcon();
QPixmap padlockPixmap(bool locked);
QPixmap logoPixmap();

void openUrl(const QString& url);

} // namespace util
