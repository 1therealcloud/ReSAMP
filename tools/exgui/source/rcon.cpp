#include "rcon.h"

#include <QFontDatabase>
#include <QHBoxLayout>
#include <QLineEdit>
#include <QNetworkDatagram>
#include <QNetworkProxy>
#include <QPlainTextEdit>
#include <QTextCursor>
#include <QVBoxLayout>

#include "util.h"

namespace {

void appendLE16(QByteArray& out, quint16 value)
{
    out.append(char(value & 0xFF));
    out.append(char((value >> 8) & 0xFF));
}

quint16 readLE16(const QByteArray& data, int offset)
{
    return quint16(quint8(data[offset])) | (quint16(quint8(data[offset + 1])) << 8);
}

} // namespace

RconConsole::RconConsole(const QString& host, int port, const QString& password, QWidget* parent)
    : QDialog(parent)
{
    setWindowTitle(QStringLiteral("Remote Console"));
    resize(640, 420);
    setSizeGripEnabled(true);

    auto* layout = new QVBoxLayout(this);
    layout->setContentsMargins(4, 4, 4, 4);
    layout->setSpacing(4);

    m_output = new QPlainTextEdit;
    m_output->setReadOnly(true);
    m_output->setFont(QFontDatabase::systemFont(QFontDatabase::FixedFont));
    m_output->setLineWrapMode(QPlainTextEdit::WidgetWidth);
    layout->addWidget(m_output, 1);

    m_input = new QLineEdit;
    m_input->setFont(QFontDatabase::systemFont(QFontDatabase::FixedFont));
    m_input->setPlaceholderText(QStringLiteral("Type a command and press Enter"));
    m_input->setEnabled(false);
    layout->addWidget(m_input);

    // RCON is raw UDP; never use a proxy for it.
    m_socket.setProxy(QNetworkProxy(QNetworkProxy::NoProxy));

    connect(m_input, &QLineEdit::returnPressed, this, &RconConsole::sendCommand);
    connect(&m_socket, &QUdpSocket::readyRead, this, &RconConsole::onReadyRead);

    connectTo(host, port, password);
}

bool RconConsole::connectTo(const QString& host, int port, const QString& password)
{
    disconnectFromServer();

    const QString resolved = util::resolveHost(host);
    QHostAddress address;
    if (resolved.isEmpty() || !address.setAddress(resolved)
        || address.protocol() != QAbstractSocket::IPv4Protocol) {
        print(QStringLiteral("ERROR: Bad host.\n"));
        return false;
    }
    if (port <= 0 || port > 65535) {
        print(QStringLiteral("ERROR: Bad port.\n"));
        return false;
    }

    m_target = address;
    m_targetPort = quint16(port);
    m_password = password.toLocal8Bit();
    const quint32 ipv4 = address.toIPv4Address();
    m_ipBytes.clear();
    m_ipBytes.append(char((ipv4 >> 24) & 0xFF));
    m_ipBytes.append(char((ipv4 >> 16) & 0xFF));
    m_ipBytes.append(char((ipv4 >> 8) & 0xFF));
    m_ipBytes.append(char(ipv4 & 0xFF));

    if (!m_socket.bind(QHostAddress(QHostAddress::AnyIPv4), 0)) {
        print(QStringLiteral("ERROR: Can't bind socket.\n"));
        m_targetPort = 0;
        return false;
    }

    m_connected = true;

    print(QStringLiteral("\n SA:MP Command Line Remote Console Client\n"));
    print(QStringLiteral(" ----------------------------------------\n"));
    print(QStringLiteral(" (C) Copyright 2005-2006 SA:MP Team, v1.0\n\n"));
    print(QStringLiteral("Remote Console: %1:%2...\n").arg(address.toString()).arg(port));

    m_input->setEnabled(true);
    m_input->setFocus();
    sendCommandText(QStringLiteral("echo RCON admin connected to server."));
    return true;
}

void RconConsole::disconnectFromServer()
{
    m_connected = false;
    m_socket.close();
    m_targetPort = 0;
    if (m_input)
        m_input->setEnabled(false);
}

void RconConsole::sendCommand()
{
    const QString command = m_input->text();
    m_input->clear();
    sendCommandText(command);
}

void RconConsole::sendCommandText(const QString& command)
{
    if (!m_connected || command.isEmpty())
        return;

    const QByteArray commandBytes = command.toLocal8Bit();
    if (commandBytes.size() > 0xFFFF || m_password.size() > 0xFFFF) {
        print(QStringLiteral("ERROR: Command or password too long.\n"));
        return;
    }

    QByteArray packet("SAMP", 4);
    packet.append(m_ipBytes);
    appendLE16(packet, m_targetPort);
    packet.append('x');
    appendLE16(packet, quint16(m_password.size()));
    packet.append(m_password);
    appendLE16(packet, quint16(commandBytes.size()));
    packet.append(commandBytes);

    if (m_socket.writeDatagram(packet, m_target, m_targetPort) < 0)
        print(QStringLiteral("ERROR: sendto failed (%1).\n").arg(m_socket.errorString()));
}

void RconConsole::onReadyRead()
{
    while (m_socket.hasPendingDatagrams()) {
        const QNetworkDatagram datagram = m_socket.receiveDatagram();
        if (!datagram.isValid())
            break;
        if (datagram.senderAddress().toIPv4Address() != m_target.toIPv4Address()
            || datagram.senderPort() != m_targetPort) {
            continue;
        }
        const QByteArray data = datagram.data();
        if (data.size() <= 13)
            continue;
        const quint16 length = readLE16(data, 11);
        if (length > data.size() - 13)
            continue;
        print(util::decodeBytes(data.mid(13, length)));
    }
}

void RconConsole::print(const QString& text)
{
    m_output->moveCursor(QTextCursor::End);
    m_output->insertPlainText(text);
    m_output->moveCursor(QTextCursor::End);
}
