#pragma once

#include <QNetworkAccessManager>
#include <QNetworkProxy>
#include <QObject>
#include <QString>
#include <QVector>

#include "launcher.h"

class QNetworkReply;

// Downloads the open.mp master list (JSON over HTTPS) and converts it to
// ServerInfo entries.
class MasterClient : public QObject
{
    Q_OBJECT

public:
    explicit MasterClient(QObject* parent = nullptr);

    void fetch(const QString& proxy, bool useSystemProxy, bool hostedOnly);
    bool isBusy() const { return m_reply != nullptr; }
    QString lastError() const { return m_lastError; }

signals:
    void finished(bool ok, const QVector<ServerInfo>& servers);
    void statusChanged(const QString& status);

private:
    void startAttempt();
    void onReplyFinished();

    QNetworkAccessManager m_manager;
    QNetworkReply* m_reply = nullptr;
    QVector<QNetworkProxy> m_candidates;
    int m_attempt = 0;
    bool m_hostedOnly = false;
    QString m_lastError;
};
