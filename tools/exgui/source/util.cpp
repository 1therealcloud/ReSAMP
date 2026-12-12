#include "util.h"

#include <QColor>
#include <QCoreApplication>
#include <QDateTime>
#include <QDesktopServices>
#include <QDir>
#include <QFile>
#include <QFileInfo>
#include <QHostAddress>
#include <QHostInfo>
#include <QImage>
#include <QLockFile>
#include <QProcess>
#include <QSettings>
#include <QStandardPaths>
#include <QUrl>

#ifndef Q_OS_WIN
#include <cerrno>
#include <cstring>
#include <fcntl.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <unistd.h>
#endif

namespace util {

namespace {

QPixmap keyedPixmap(const QString& path, const QColor& key)
{
    QImage image(path);
    if (image.isNull())
        return QPixmap();
    image = image.convertToFormat(QImage::Format_ARGB32);
    const QRgb transparent = key.rgb() & 0x00FFFFFF;
    for (int y = 0; y < image.height(); ++y) {
        auto* line = reinterpret_cast<QRgb*>(image.scanLine(y));
        for (int x = 0; x < image.width(); ++x) {
            if ((line[x] & 0x00FFFFFF) == transparent)
                line[x] = 0;
        }
    }
    return QPixmap::fromImage(image);
}

bool isIPv4(const QString& host, QHostAddress* out = nullptr)
{
    QHostAddress address;
    if (!address.setAddress(host) || address.protocol() != QAbstractSocket::IPv4Protocol)
        return false;
    if (out)
        *out = address;
    return true;
}

#ifndef Q_OS_WIN
QString legacyUserFilesPath()
{
    // Older Linux builds stored favorites in the Documents folder.
    QString documents = QStandardPaths::writableLocation(QStandardPaths::DocumentsLocation);
    if (documents.isEmpty())
        documents = QDir::homePath();
    return QDir(documents).filePath(QStringLiteral("GTA San Andreas User Files/SAMP/"));
}
#endif

QString firstIPv4(const QHostInfo& info)
{
    const auto addresses = info.addresses();
    for (const QHostAddress& address : addresses) {
        if (address.protocol() == QAbstractSocket::IPv4Protocol)
            return address.toString();
    }
    return QString();
}

} // namespace

QString addrPort(const ServerInfo& server)
{
    return server.address + QLatin1Char(':') + QString::number(server.port);
}

QString queryKey(const ServerInfo& server)
{
    return addrPort(server) + QLatin1Char('#') + QString::number(server.tag);
}

QString extractFilePath(const QString& path)
{
    const int slash = qMax(path.lastIndexOf(QLatin1Char('/')), path.lastIndexOf(QLatin1Char('\\')));
    return slash < 0 ? QString() : path.left(slash + 1);
}

bool fileExists(const QString& path)
{
    return !path.isEmpty() && QFileInfo(path).isFile();
}

QString decodeBytes(const QByteArray& raw)
{
    // Favorites files written by the Windows client use the ANSI code page,
    // files written by this build use the local 8-bit encoding (UTF-8 on Linux).
    // Prefer the platform encoding and fall back to UTF-8 for the bytes that are
    // not valid in it.
#ifdef Q_OS_WIN
    QString text = QString::fromLocal8Bit(raw);
    if (text.contains(QChar::ReplacementCharacter))
        text = QString::fromUtf8(raw);
#else
    QString text = QString::fromUtf8(raw);
    if (text.contains(QChar::ReplacementCharacter))
        text = QString::fromLocal8Bit(raw);
#endif
    return text;
}

QString userFilesPath()
{
#ifdef Q_OS_WIN
    QString documents = QStandardPaths::writableLocation(QStandardPaths::DocumentsLocation);
    if (documents.isEmpty())
        documents = QDir::homePath();
    return QDir(documents).filePath(QStringLiteral("GTA San Andreas User Files/SAMP/"));
#else
    // The native Linux client keeps its user files under XDG_DATA_HOME,
    // e.g. /home/user/.local/share/GTA San Andreas User Files/SAMP/.
    QString data = QStandardPaths::writableLocation(QStandardPaths::GenericDataLocation);
    if (data.isEmpty())
        data = QDir::homePath() + QStringLiteral("/.local/share");
    return QDir(data).filePath(QStringLiteral("GTA San Andreas User Files/SAMP")) + QLatin1Char('/');
#endif
}

QString userDataPath()
{
    return userFilesPath() + QStringLiteral("USERDATA.DAT");
}

void ensureUserFilesFolders()
{
    QDir().mkpath(userFilesPath());
    QDir().mkpath(userFilesPath() + QStringLiteral("cache"));

#ifndef Q_OS_WIN
    // One-time migration of favorites created by older builds that stored them
    // in the Documents folder.
    const QString legacyData = legacyUserFilesPath() + QStringLiteral("USERDATA.DAT");
    if (!QFileInfo::exists(userDataPath()) && QFileInfo::exists(legacyData))
        QFile::copy(legacyData, userDataPath());
#endif
}

bool acquireSingleInstance()
{
    struct InstanceLock {
        QLockFile* file = nullptr;
        ~InstanceLock() { delete file; }
    };
    static InstanceLock lock;
    if (lock.file)
        return true;

    QString user = qEnvironmentVariable("USER");
    if (user.isEmpty())
        user = qEnvironmentVariable("USERNAME");
    if (user.isEmpty())
        user = QStringLiteral("user");

    QStringList directories;
    const QString runtime = QStandardPaths::writableLocation(QStandardPaths::RuntimeLocation);
    if (!runtime.isEmpty())
        directories << runtime;
    directories << QDir::tempPath();

    for (const QString& directory : directories) {
        auto* file = new QLockFile(QDir(directory).filePath(QStringLiteral("samp-launcher-%1.lock").arg(user)));
        file->setStaleLockTime(30000);
        if (file->tryLock(200)) {
            lock.file = file;
            return true;
        }
        const bool permissionDenied = file->error() == QLockFile::PermissionError;
        delete file;
        if (permissionDenied)
            continue; // try the next location
        return false;     // another instance owns the lock
    }

    // No writable location for the lock file: single-instance enforcement is
    // best effort, so do not prevent the launcher from starting.
    return true;
}

QString resolveHost(const QString& host)
{
    QHostAddress address;
    if (isIPv4(host, &address))
        return address.toString();
    return firstIPv4(QHostInfo::fromName(host));
}

QString detectGameExecutable()
{
    QStringList candidates;

    const QString custom = qEnvironmentVariable("SAMP_GTA_EXE");
    if (!custom.isEmpty())
        candidates.prepend(custom);

#ifdef Q_OS_WIN
    const QStringList registryKeys = {
        QStringLiteral("HKEY_CURRENT_USER\\SOFTWARE\\Rockstar Games\\GTA San Andreas\\Installation"),
        QStringLiteral("HKEY_LOCAL_MACHINE\\SOFTWARE\\Rockstar Games\\GTA San Andreas\\Installation"),
        QStringLiteral("HKEY_LOCAL_MACHINE\\SOFTWARE\\WOW6432Node\\Rockstar Games\\GTA San Andreas\\Installation"),
    };
    for (const QString& key : registryKeys) {
        QSettings registry(key, QSettings::NativeFormat);
        QString exe = registry.value(QStringLiteral("ExePath")).toString().trimmed();
        // The original client stores the path surrounded by quotes.
        if (exe.size() >= 2 && exe.startsWith(QLatin1Char('"')) && exe.endsWith(QLatin1Char('"')))
            exe = exe.mid(1, exe.size() - 2);
        if (!exe.isEmpty())
            candidates << exe;
    }
    candidates << QStringLiteral("C:/Program Files/Rockstar Games/GTA San Andreas/gta_sa.exe");
    candidates << QStringLiteral("C:/Program Files (x86)/Rockstar Games/GTA San Andreas/gta_sa.exe");
#else
    // Linux uses the native gta_sa binary, not gta_sa.exe through Wine.
    const QString nativeExe = QStandardPaths::findExecutable(QStringLiteral("gta_sa"));
    if (!nativeExe.isEmpty())
        candidates << nativeExe;
    const QString nativeExeDash = QStandardPaths::findExecutable(QStringLiteral("gta-sa"));
    if (!nativeExeDash.isEmpty())
        candidates << nativeExeDash;

    candidates << QDir::homePath() + QStringLiteral("/gta_sa");
    candidates << QStringLiteral("/usr/local/bin/gta_sa");
    candidates << QStringLiteral("/usr/bin/gta_sa");
    candidates << QStringLiteral("/opt/gta_sa/gta_sa");
#endif

    for (const QString& candidate : candidates) {
        if (fileExists(candidate))
            return QDir::toNativeSeparators(QFileInfo(candidate).absoluteFilePath());
    }
    return QString();
}

QString pickGameExecutable(const QString& directory)
{
    QDir dir(directory);
    if (!dir.exists())
        return QString();
    const QStringList entries = dir.entryList(QDir::Files);
#ifdef Q_OS_WIN
    const QStringList wanted = {
        QStringLiteral("gta_sa.exe"),
        QStringLiteral("gta-sa.exe"),
    };
#else
    const QStringList wanted = {
        QStringLiteral("gta_sa"),
        QStringLiteral("gta-sa"),
    };
#endif
    for (const QString& name : wanted) {
        for (const QString& entry : entries) {
            if (entry.compare(name, Qt::CaseInsensitive) == 0)
                return QDir::toNativeSeparators(dir.absoluteFilePath(entry));
        }
    }
    return QString();
}

// The log is world-readable and outlives the launcher, so a server password
// must not be written into it.
QStringList argumentsForLog(const QStringList& arguments)
{
    QStringList logged = arguments;
    const int at = logged.indexOf(QStringLiteral("-z"));
    if (at >= 0 && at + 1 < logged.size())
        logged[at + 1] = QStringLiteral("***");
    return logged;
}

QByteArray makeLaunchPreamble(const QString& executable, const QStringList& arguments,
                              const QString& workDir)
{
    QByteArray preamble;
    preamble += "SA-MP launcher: starting the game\n";
    preamble += "time: " + QDateTime::currentDateTime().toString(Qt::ISODate).toLocal8Bit() + "\n";
    preamble += "program: " + QFile::encodeName(executable) + "\n";
    preamble += "cwd: " + QFile::encodeName(workDir) + "\n";
    preamble += "args: " + argumentsForLog(arguments).join(QLatin1Char(' ')).toLocal8Bit() + "\n\n";
    return preamble;
}

// Windows path: QProcess::startDetached() keeps the game alive after the
// launcher exits and lets us redirect its stdout/stderr to the launch log.
[[maybe_unused]] bool startDetachedWithLog(const QString& executable,
                                           const QStringList& arguments,
                                           const QString& workDir,
                                           const QString& logPath,
                                           const QByteArray& preamble,
                                           QString* error)
{
    QFile logFile(logPath);
    if (!logFile.open(QIODevice::WriteOnly | QIODevice::Truncate)) {
        // The log is not writable: still start the game detached.
        if (!QProcess::startDetached(executable, arguments, workDir)) {
            if (error)
                *error = QStringLiteral("Unable to execute.\n(%1)").arg(executable);
            return false;
        }
        return true;
    }
    logFile.write(preamble);
    logFile.close();

    QProcess process;
    process.setProgram(executable);
    process.setArguments(arguments);
    process.setWorkingDirectory(workDir);
    process.setStandardInputFile(QProcess::nullDevice());
    process.setStandardOutputFile(logPath, QIODevice::Append);
    process.setStandardErrorFile(logPath, QIODevice::Append);

    qint64 pid = 0;
    if (!process.startDetached(&pid)) {
        QFile errorLog(logPath);
        if (errorLog.open(QIODevice::Append)) {
            errorLog.write(QStringLiteral("ERROR: %1\n").arg(process.errorString()).toLocal8Bit());
            errorLog.close();
        }
        if (error) {
            *error = QStringLiteral("Unable to execute.\n\nProgram: %1\nDirectory: %2\nError: %3")
                         .arg(executable, workDir, process.errorString());
        }
        return false;
    }
    return true;
}

#ifndef Q_OS_WIN
QStringList missingLibraries(const QString& executable)
{
    QProcess lddProcess;
    lddProcess.start(QStringLiteral("ldd"), QStringList{executable});
    if (!lddProcess.waitForStarted(1000))
        return {};
    if (!lddProcess.waitForFinished(3000)) {
        lddProcess.kill();
        lddProcess.waitForFinished(1000);
        return {};
    }

    const QString output = QString::fromLocal8Bit(lddProcess.readAllStandardOutput()
                                                  + lddProcess.readAllStandardError());
    QStringList missing;
    const QStringList lines = output.split(QLatin1Char('\n'), Qt::SkipEmptyParts);
    for (const QString& line : lines) {
        if (line.contains(QStringLiteral("=> not found"))
            || line.contains(QStringLiteral("cannot open shared object file"))
            || line.contains(QStringLiteral("error while loading shared libraries"))) {
            missing.append(line.trimmed());
        }
    }
    return missing;
}

// Starts the game in its own session (double fork + setsid) so it is a fully
// separate process that survives the launcher.  A pipe reports exec/chdir
// failures back to the launcher.  The game's stdout/stderr go to a log file,
// which is also where the dynamic loader writes missing-library errors.
bool startNativeGame(const QString& executable, const QStringList& arguments,
                     const QString& workDir, const QString& logPath,
                     const QByteArray& preamble, QString* error)
{
    const QByteArray programBytes = QFile::encodeName(executable);
    const QByteArray workDirBytes = QFile::encodeName(workDir);
    const QByteArray logPathBytes = QFile::encodeName(logPath);

    QVector<QByteArray> argumentBytes;
    argumentBytes.reserve(arguments.size() + 1);
    argumentBytes.append(programBytes);
    for (const QString& argument : arguments)
        argumentBytes.append(argument.toLocal8Bit());

    QVector<char*> argv;
    argv.reserve(argumentBytes.size() + 1);
    for (QByteArray& argument : argumentBytes)
        argv.append(argument.data());
    argv.append(nullptr);

    int pipeFds[2];
    if (::pipe(pipeFds) != 0) {
        if (error)
            *error = QStringLiteral("Unable to create a process pipe: %1")
                         .arg(QString::fromLocal8Bit(::strerror(errno)));
        return false;
    }
    ::fcntl(pipeFds[1], F_SETFD, FD_CLOEXEC);

    const pid_t pid = ::fork();
    if (pid < 0) {
        const int forkError = errno;
        ::close(pipeFds[0]);
        ::close(pipeFds[1]);
        if (error)
            *error = QStringLiteral("Unable to fork the game process: %1")
                         .arg(QString::fromLocal8Bit(::strerror(forkError)));
        return false;
    }

    if (pid == 0) {
        ::close(pipeFds[0]);
        ::setsid();

        const pid_t secondPid = ::fork();
        if (secondPid < 0) {
            const int forkError = errno;
            (void)::write(pipeFds[1], &forkError, sizeof(forkError));
            ::_exit(127);
        }
        if (secondPid > 0)
            ::_exit(0);

        if (::chdir(workDirBytes.constData()) != 0) {
            const int chdirError = errno;
            (void)::write(pipeFds[1], &chdirError, sizeof(chdirError));
            ::_exit(127);
        }

        const int logFd = ::open(logPathBytes.constData(), O_WRONLY | O_CREAT | O_TRUNC, 0644);
        if (logFd >= 0) {
            ::dup2(logFd, STDOUT_FILENO);
            ::dup2(logFd, STDERR_FILENO);
            if (logFd > STDERR_FILENO)
                ::close(logFd);
        }

        const int nullFd = ::open("/dev/null", O_RDONLY);
        if (nullFd >= 0) {
            ::dup2(nullFd, STDIN_FILENO);
            if (nullFd > STDERR_FILENO)
                ::close(nullFd);
        }

        if (!preamble.isEmpty())
            (void)::write(STDERR_FILENO, preamble.constData(), size_t(preamble.size()));

        ::execv(programBytes.constData(), argv.data());
        const int execError = errno;
        (void)::write(pipeFds[1], &execError, sizeof(execError));
        ::_exit(127);
    }

    ::close(pipeFds[1]);
    int status = 0;
    while (::waitpid(pid, &status, 0) < 0 && errno == EINTR) {
    }

    int childError = 0;
    ssize_t received = 0;
    do {
        received = ::read(pipeFds[0], &childError, sizeof(childError));
    } while (received < 0 && errno == EINTR);
    ::close(pipeFds[0]);

    if (received == ssize_t(sizeof(childError))) {
        if (error) {
            *error = QStringLiteral("Unable to start the game.\n\nProgram: %1\nDirectory: %2\nError: %3")
                         .arg(executable, workDir, QString::fromLocal8Bit(::strerror(childError)));
        }
        return false;
    }

    return true;
}
#endif

bool launchGame(const QString& executable, const QString& ip, int port,
                const QString& nickname, const QString& password, bool windowed,
                QString* error)
{
    const QFileInfo executableInfo(executable);
    if (!executableInfo.isFile()) {
        if (error)
            *error = QStringLiteral("GTA: San Andreas executable not found.\n(%1)").arg(executable);
        return false;
    }

    QStringList arguments;
    arguments << QStringLiteral("-c")
              << QStringLiteral("-n") << nickname
              << QStringLiteral("-h") << ip
              << QStringLiteral("-p") << QString::number(port);
    if (!password.isEmpty())
        arguments << QStringLiteral("-z") << password;
    if (windowed)
        arguments << QStringLiteral("-w");

    const QString workDir = executableInfo.absolutePath();
    QDir().mkpath(userFilesPath());
    const QString logPath = userFilesPath() + QStringLiteral("game-launch.log");
    const QByteArray preamble = makeLaunchPreamble(executable, arguments, workDir);

#ifdef Q_OS_WIN
    return startDetachedWithLog(executable, arguments, workDir, logPath, preamble, error);
#else
    if (executable.endsWith(QStringLiteral(".exe"), Qt::CaseInsensitive)) {
        if (error)
            *error = QStringLiteral("On Linux the launcher starts the native gta_sa binary. "
                                    "Please select gta_sa instead of gta_sa.exe.");
        return false;
    }
    if (!executableInfo.isExecutable()) {
        if (error)
            *error = QStringLiteral("%1 is not executable.\n\nRun: chmod +x \"%1\"")
                         .arg(executable);
        return false;
    }

    const QStringList missing = missingLibraries(executable);
    if (!missing.isEmpty()) {
        if (error)
            *error = QStringLiteral("The game cannot start because required libraries are missing:\n\n%1\n\n"
                                    "Install the missing packages and try again.")
                         .arg(missing.join(QLatin1Char('\n')));
        return false;
    }

    // The native Linux client loads models/audio/data relative to its
    // installation directory.  User files and the launch log stay in the XDG
    // data directory, the game itself runs from its own folder.
    return startNativeGame(executable, arguments, workDir, logPath, preamble, error);
#endif
}

QIcon icon(int index)
{
    static const char* const names[IcCount] = {
        "settings", "copy_info", "master_update", "about", "help", "padlock", "connect",
        "refresh", "add_server", "delete_server", "properties", "export", "import", "exit",
        "website", "console",
    };
    static QVector<QIcon> cache;
    if (cache.isEmpty()) {
        cache.resize(IcCount);
        for (int i = 0; i < IcCount; ++i)
            cache[i] = QIcon(QStringLiteral(":/resource/icons/%1.ico").arg(QString::fromLatin1(names[i])));
    }
    if (index < 0 || index >= IcCount)
        return QIcon();
    return cache[index];
}

QIcon appIcon()
{
    return QIcon(QStringLiteral(":/resource/samp.ico"));
}

QPixmap padlockPixmap(bool locked)
{
    static QPixmap unlocked;
    static QPixmap lockedPixmap;
    if (unlocked.isNull()) {
        unlocked = keyedPixmap(QStringLiteral(":/resource/imPadlock.bmp"), QColor(255, 0, 255));
        lockedPixmap = keyedPixmap(QStringLiteral(":/resource/imPadlocked.bmp"), QColor(255, 0, 255));
    }
    return locked ? lockedPixmap : unlocked;
}

QPixmap logoPixmap()
{
    static QPixmap logo;
    if (logo.isNull())
        logo = keyedPixmap(QStringLiteral(":/resource/imLogo.bmp"), QColor(255, 0, 255));
    return logo;
}

void openUrl(const QString& url)
{
    QString target = url.trimmed();
    if (target.isEmpty())
        return;
    if (target.indexOf(QStringLiteral("://")) < 0)
        target.prepend(QStringLiteral("http://"));
    QDesktopServices::openUrl(QUrl(target));
}

} // namespace util
