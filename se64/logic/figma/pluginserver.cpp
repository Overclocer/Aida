#include "pluginserver.h"

namespace
{
constexpr quint8 DELIMITER = 0xFF;
constexpr quint8 ESC = 0xFE;

QByteArray encodeElements(const QList<QByteArray>& elements)
{
    QByteArray result;
    for (const auto& el : elements)
    {
        for (const auto b : el)
        {
            const auto ub = static_cast<quint8>(b);
            if (ub == DELIMITER || ub == ESC)
                result.append(static_cast<char>(ESC));
            result.append(b);
        }
        result.append(static_cast<char>(DELIMITER));
    }
    return result;
}
} // namespace

using namespace Aida;

PluginServer::PluginServer(QObject* parent) : QObject{parent}
{
    _pluginServer = new QWebSocketServer(QStringLiteral("Aida Plugin Server"), QWebSocketServer::NonSecureMode, this);
    connect(_pluginServer, &QWebSocketServer::newConnection, this, &PluginServer::newConnection);
}

PluginServer::~PluginServer()
{
    close();
}

int PluginServer::getPort() const
{
    return _port;
}

void PluginServer::setPort(const int port)
{
    if (_port != port)
    {
        _port = port;
    }
}

std::optional<QString> PluginServer::open()
{
    if (_pluginServer->listen(QHostAddress::Any, _port))
    {
        return std::nullopt;
    }

    return _pluginServer->errorString();
}

void PluginServer::close()
{
    _pluginServer->close();
    delete _pluginClient;
}

void PluginServer::sendTextColor(const QString& nodeName, const QString& hexColor)
{
    if (_pluginClient == nullptr)
    {
        qWarning() << "sendTextColor: plugin client not connected";
        return;
    }

    const QByteArray typeTag(1, static_cast<char>(0x05));
    const QByteArray nameBytes = nodeName.toUtf8();
    const QByteArray colorBytes = hexColor.toUtf8();

    const QByteArray message = encodeElements({typeTag, nameBytes, colorBytes});
    _pluginClient->sendBinaryMessage(message);
}

bool PluginServer::isOpened() const
{
    return _pluginServer->isListening();
}

bool PluginServer::isConnected() const
{
    return _pluginClient != nullptr;
}

void PluginServer::newConnection()
{
    QWebSocket* pSocket = _pluginServer->nextPendingConnection();

    if (_pluginClient != nullptr)
    {
        pSocket->close();
    }
    else
    {
        _pluginClient = pSocket;

        connect(_pluginClient, &QWebSocket::textMessageReceived, this, &PluginServer::textMessageReceived);
        connect(_pluginClient, &QWebSocket::binaryMessageReceived, this, &PluginServer::binaryMessageReceived);
        connect(_pluginClient, &QWebSocket::disconnected, this, &PluginServer::socketDisconnected);
    }
}

void PluginServer::textMessageReceived(const QString& message)
{
}

void PluginServer::binaryMessageReceived(const QByteArray& message)
{
}

void PluginServer::socketDisconnected()
{
    auto* pClient = qobject_cast<QWebSocket*>(sender());

    if (pClient != nullptr)
    {
        if (pClient == _pluginClient)
        {
            _pluginClient->deleteLater();
            _pluginClient = nullptr;
        }
        else
        {
            pClient->deleteLater();
        }
    }
}
