#include "pluginserver.h"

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
