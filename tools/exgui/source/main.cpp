#include <QApplication>
#include <QMessageBox>

#include "mainwindow.h"
#include "util.h"
#include "win32style.h"

int main(int argc, char** argv)
{
#if QT_VERSION < QT_VERSION_CHECK(6, 0, 0)
    QApplication::setAttribute(Qt::AA_EnableHighDpiScaling);
    QApplication::setAttribute(Qt::AA_UseHighDpiPixmaps);
#endif

    QApplication application(argc, argv);
    win32style::apply(application);
    QApplication::setApplicationName(QStringLiteral("samp"));
    QApplication::setApplicationDisplayName(QStringLiteral("San Andreas Multiplayer"));
    QApplication::setOrganizationName(QStringLiteral("SAMP"));
    QApplication::setWindowIcon(util::appIcon());

    // the lock comes first: a host:port argument or a samp:// URL must not start
    // a second game behind the running launcher's back
    if (!util::acquireSingleInstance()) {
        QMessageBox::critical(nullptr, QObject::tr("SA-MP Error"),
                              QObject::tr("SA:MP is already running.\n\n"
                                          "You can only run one instance at a time."));
        return 0;
    }

    MainWindow window;

    // A "host:port" argument (or the Play action of a samp:// URL) launches the
    // game and quits without showing the browser.
    if (!window.handleCommandLine(QApplication::arguments()))
        return 0;

    window.show();
    return application.exec();
}
