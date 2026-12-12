#pragma once

#include <QColor>
#include <QDialog>
#include <QString>
#include <QVector>

#include "launcher.h"

class QCheckBox;
class QLineEdit;
class QRadioButton;
class QTimer;

namespace dialogs {

QString inputQuery(QWidget* parent, const QString& title, const QString& prompt,
                   const QString& value, bool* ok = nullptr);
void showError(QWidget* parent, const QString& text);
void showInfo(QWidget* parent, const QString& text);
bool confirm(QWidget* parent, const QString& text);

} // namespace dialogs

// Scrolling credits window from the original launcher.
class AboutDialog : public QDialog
{
    Q_OBJECT

public:
    explicit AboutDialog(QWidget* parent = nullptr);

protected:
    void paintEvent(QPaintEvent* event) override;
    void showEvent(QShowEvent* event) override;
    void hideEvent(QHideEvent* event) override;
    void mousePressEvent(QMouseEvent* event) override;
    void mouseReleaseEvent(QMouseEvent* event) override;

private:
    struct CreditLine {
        QString text;
        QColor color;
        bool bold = false;
        bool spacer = false;
    };

    QVector<CreditLine> m_lines;
    QTimer* m_timer = nullptr;
    int m_rollY = 300;
    bool m_pressed = false;
};

class ServerPropertiesDialog : public QDialog
{
    Q_OBJECT

public:
    explicit ServerPropertiesDialog(const ServerInfo& server, QWidget* parent = nullptr);

    bool connectRequested() const { return m_connectRequested; }
    QString serverPassword() const;
    QString rconPassword() const;

private:
    QLineEdit* m_serverPassword = nullptr;
    QLineEdit* m_rconPassword = nullptr;
    bool m_connectRequested = false;
};

class SettingsDialog : public QDialog
{
    Q_OBJECT

public:
    SettingsDialog(const QString& gameExecutable, const QString& modelCache,
                   const QString& proxy, QWidget* parent = nullptr);

    QString gameExecutable() const;
    QString modelCache() const;
    QString proxy() const;
    bool useSystemProxy() const;
    bool startWindowed() const;

private:
    QLineEdit* m_gamePath = nullptr;
    QLineEdit* m_cachePath = nullptr;
    QLineEdit* m_proxy = nullptr;
    QCheckBox* m_useSystemProxy = nullptr;
    QCheckBox* m_startWindowed = nullptr;
    QCheckBox* m_saveServerPasswords = nullptr;
    QCheckBox* m_saveRconPasswords = nullptr;
};

class ImportFavoritesDialog : public QDialog
{
    Q_OBJECT

public:
    explicit ImportFavoritesDialog(QWidget* parent = nullptr);

    bool addToCurrent() const;

private:
    QRadioButton* m_add = nullptr;
};

class ExportFavoritesDialog : public QDialog
{
    Q_OBJECT

public:
    explicit ExportFavoritesDialog(QWidget* parent = nullptr);

    bool includePasswords() const;

private:
    QCheckBox* m_include = nullptr;
};

class WebRunDialog : public QDialog
{
    Q_OBJECT

public:
    enum Action {
        Cancelled = 0,
        Play = 1,
        AddToFavorites = 2
    };

    explicit WebRunDialog(const QString& text, QWidget* parent = nullptr);
};

class RconConfigDialog : public QDialog
{
    Q_OBJECT

public:
    RconConfigDialog(const QString& defaultHost, const QString& defaultPassword,
                     QWidget* parent = nullptr);

    QString host() const { return m_hostName; }
    int port() const { return m_port; }
    QString password() const;

    void accept() override;

private:
    QLineEdit* m_host = nullptr;
    QLineEdit* m_password = nullptr;
    QString m_hostName;
    int m_port = kRconDefaultPort;
};
