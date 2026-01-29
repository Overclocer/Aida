#include "wsserver.h"

using namespace Aida;

WSServer::WSServer(QObject* parent) : QObject{parent}, _server(new QWebSocketServer(QStringLiteral("Aida WSServer"), QWebSocketServer::NonSecureMode, this))
{
    connect(&_timer, &QTimer::timeout, this, &WSServer::onTimeout);
    _timer.setSingleShot(true);
}

WSServer::~WSServer()
{
    if (_server)
    {
        _server->close();
    }

    if (_client)
    {
        delete _client;
        _client = nullptr;
    }
}

std::optional<QString> WSServer::open()
{
    if (_server->isListening())
    {
        qDebug() << "Server: already is listening";
        return "Сервер WS уже запущен";
    }

    if (_server->listen(QHostAddress::Any, _port))
    {
        qDebug() << "Server: started on port - " << _port;

        connect(_server, &QWebSocketServer::newConnection, this, &WSServer::onNewConnection, Qt::UniqueConnection);
        return std::nullopt;
    }

    return "Произошла ошибка при запуске сервера WS";
}

void WSServer::close()
{
    if (_client)
    {
        _client->disconnect(this);
        _client->close(QWebSocketProtocol::CloseCodeNormal, QStringLiteral("Server shutdown"));
        _client->deleteLater();
        _client = nullptr;
        qDebug() << "Server: client disconnected while server stopping..";
    }

    if (_server->isListening())
    {
        _server->disconnect(this);
        _server->close();

        qDebug() << "Server: stopped";
    }
}

bool WSServer::isOpened() const
{
    return _server->isListening();
}

bool WSServer::isConnected() const
{
    return _client != nullptr;
}

bool WSServer::addTask(WSServer::TaskMessage task)
{
    std::lock_guard<std::mutex> lock(_tasksMutex);
    _tasks.enqueue(std::move(task));
    return true;
}

bool WSServer::execTasks()
{
    TaskMessage task;
    {
        std::lock_guard<std::mutex> lock(_tasksMutex);
        if (_tasks.empty() || !_client)
        {
            _lastTask = {};
            _tasks.clear();
            return false;
        }
        _lastTask = _tasks.dequeue(); // TODO: ?????
        task = _lastTask;
    }

    QVector<QByteArray> msg;
    msg.append(QByteArray());
    msg.last().append(static_cast<char>(task._type));

    for (const auto& item : task._data)
    {
        msg.append(QByteArray());
        msg.last().append(item);
    }

    emit taskStarted(task);

    _client->sendBinaryMessage(encode(msg));
    _timer.start(task._timeTimeoutMs);
    return true;
}

void WSServer::onNewConnection()
{
    QWebSocket* socket = _server->nextPendingConnection();

    if (!socket)
    {
        qDebug() << "Server: nextPendingConnection() returned nullptr";
        return;
    }
    // Если клиент уже есть, не подключаем.
    if (_client)
    {
        delete socket;
        qDebug() << "Server: client already connected";

        return;
    }

    qDebug() << "Server: Client connected";
    _client = socket;

    connect(_client, &QWebSocket::textMessageReceived, this, &WSServer::onTextMessageReceived);
    connect(_client, &QWebSocket::disconnected, this, &WSServer::onSocketDisconnected);
    connect(_client, &QWebSocket::binaryMessageReceived, this, &WSServer::onBinaryMessageReceived);

    emit clientConnected();
}

void WSServer::onTextMessageReceived(const QString& message)
{
    QWebSocket* client = qobject_cast<QWebSocket*>(sender());
}

void WSServer::onBinaryMessageReceived(const QByteArray& message)
{
    _timer.stop();

    QWebSocket* client = qobject_cast<QWebSocket*>(sender());

    if (_lastTask._type == TypeMessage::Empty)
    {
        return;
    }

    TaskMessageResponse response;
    response._type = _lastTask._type;
    response._status = WSServer::TaskMessageResponseStatus::Ok;
    response._data = decode(message);

    emit taskFinished(response);

    if (!execTasks())
    {
        emit tasksEnd();
    }
}

void WSServer::onSocketDisconnected()
{
    QWebSocket* client = qobject_cast<QWebSocket*>(sender());

    qDebug() << "Client disconnected";

    if (client)
    {
        _client->disconnect(this);
        _client->deleteLater();
        _client = nullptr;

        client->deleteLater();

        emit clientDisconnected();
    }
}

void WSServer::onTimeout()
{
    TaskMessageResponse response;
    response._type = _lastTask._type;
    response._status = WSServer::TaskMessageResponseStatus::Timeout;

    emit taskFinished(response);

    if (!execTasks())
    {
        emit tasksEnd();
    }
}

QByteArray WSServer::encode(const QVector<QByteArray>& elements)
{
    QByteArray result;

    for (const auto& el : elements)
    {
        for (char b : el)
        {
            if (b == Delimiter || b == Esc)
            {
                result.append(Esc);
            }
            result.append(b);
        }
        result.append(Delimiter);
    }

    return result;
}

QVector<QByteArray> WSServer::decode(const QByteArray& bytes)
{
    QVector<QByteArray> elements;
    QByteArray temp;

    int i = 0;
    while (i < bytes.size())
    {
        char b = bytes[i++];
        if (b == Esc)
        {
            if (i < bytes.size())
            {
                temp.append(bytes[i++]);
            }
        }
        else if (b == Delimiter)
        {
            elements.append(temp);
            temp.clear();
        }
        else
        {
            temp.append(b);
        }
    }

    return elements;
}
