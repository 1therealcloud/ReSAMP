#pragma once

#include <QByteArray>
#include <QDialog>
#include <QHostAddress>
#include <QString>
#include <QUdpSocket>

class QLineEdit;
class QPlainTextEdit;

// In-application replacement for the Win32 console window the original
// launcher opened for RCON commands.
class RconConsole : public QDialog
{
    Q_OBJECT

public:
    RconConsole(const QString& host, int port, const QString& password,
                QWidget* parent = nullptr);

    bool connectTo(const QString& host, int port, const QString& password);

private slots:
    void onReadyRead();
    void sendCommand();

private:
    void sendCommandText(const QString& command);
    void print(const QString& text);
    void disconnectFromServer();

    QUdpSocket m_socket;
    QPlainTextEdit* m_output = nullptr;
    QLineEdit* m_input = nullptr;
    QHostAddress m_target;
    quint16 m_targetPort = 0;
    QByteArray m_password;
    QByteArray m_ipBytes;
    bool m_connected = false;
};
