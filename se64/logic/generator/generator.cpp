#include "generator.h"

#include "excelreader.h"
#include <QDir>
#include <QImage>
#include <QtConcurrent/QtConcurrent>

using namespace Aida;

Generator::Generator(QObject* parent) : QObject{parent}
{
    connect(&_server, &WSServer::clientConnected, this, &Generator::clientConnected);
    connect(&_server, &WSServer::clientDisconnected, this, &Generator::clientDisconnected);
    connect(&_server, &WSServer::taskStarted, this, &Generator::taskStarted);
    connect(&_server, &WSServer::taskFinished, this, &Generator::taskFinished);
    connect(&_server, &WSServer::tasksEnd, this, &Generator::tasksEnd);

    restartServer();
    _matching.append(Matching());
}

void Generator::addMessage(const QString& msg)
{
    _lastMessage = "[" + QDateTime::currentDateTime().toString("HH:mm:ss") + "]: " + msg;
    emit lastMessageChanged();
}

QString Generator::getLastMessage() const
{
    return _lastMessage;
}

bool Generator::getLock() const
{
    return _lock;
}

void Generator::setLock(const bool lock, const int prior)
{
    if (_lock != lock)
    {
        if (prior >= _lockPrior)
        {
            _lock = lock;
            emit lockChanged();
        }
    }
    else
    {
        _lockPrior = prior;
    }
}

void Generator::restartServer()
{
    _server.close();
    std::optional<QString> started = _server.open();
    if (started.has_value())
    {
        addMessage(started.value());
    }
    else
    {
        addMessage("Сервер WS запущен");
    }
}

void Generator::clientConnected()
{
    addMessage("Плагин подключен");

    setLock(true, 10);
    _server.addTask({._type = WSServer::TypeMessage::RequestPage, ._timeTimeoutMs = 3000});
    _server.addTask({._type = WSServer::TypeMessage::RequestNodes, ._timeTimeoutMs = 3000});
    _server.execTasks();
}

void Generator::clientDisconnected()
{
    addMessage("Плагин отключен");
}

void Generator::taskStarted(const WSServer::TaskMessage& task)
{
    qDebug() << "task started";

    switch (task._type)
    {
    case WSServer::TypeMessage::RequestPage:
        addMessage("Запрос текущей страницы с плагина...");
        break;
    default:
        break;
    }
}

void Generator::taskFinished(const WSServer::TaskMessageResponse& response)
{
    qDebug() << "task finished";

    if (response._status == WSServer::TaskMessageResponseStatus::Timeout)
    {
        addMessage("Задача отменена - таймаут");
        return;
    }

    switch (response._type)
    {
    case WSServer::TypeMessage::RequestPage:
        addMessage("Страница получена, обработка...");
        handlerRequestPage(response._data);
        break;
    case WSServer::TypeMessage::RequestNodes:
        addMessage("Ноды получены");
        handlerRequestNodes(response._data);
        break;
    default:
        break;
    }
}

void Generator::tasksEnd()
{
    setLock(false, 10);
    qDebug() << "tasks end";
}

void Generator::handlerRequestPage(const QVector<QByteArray>& page)
{
    setLock(true, 11);

    if (page.size() < 1)
    {
        addMessage("Не получилось декодировать текущую страницу");
        return;
    }

    QPointer<Generator> self = this;

    QtConcurrent::run([page, self]() {
        if (!self)
        {
            return;
        }

        QImage img;
        if (!img.loadFromData(page[0], "PNG"))
        {
            self->addMessage("Не получилось декодировать текущую страницу");
            return;
        }

        QMetaObject::invokeMethod(
            self,
            [self, img]() {
                self->pageReceived(img);
                self->setLock(false, 11);
                self->addMessage("Текущая страница загружена");
            },
            Qt::QueuedConnection);
    });
}

void Generator::handlerRequestNodes(const QVector<QByteArray>& nodes)
{
    _nodes.clear();
    for (const auto& item : nodes)
    {
        _nodes.append(QString::fromUtf8(item));
    }
    emit nodesChanged();
}

void Generator::resetImage()
{
    addMessage("Запрос текущей страницы с плагина...");

    setLock(true, 10);
    _server.addTask({._type = WSServer::TypeMessage::RequestPage, ._timeTimeoutMs = 3000});
    _server.execTasks();
}

QStringList Generator::getNodes()
{
    return _nodes;
}

void Generator::openFile(const QString& file)
{
    const QUrl url(file);
    const QString path = url.toLocalFile();

    const QFileInfo fi(path);
    const QString extension = fi.suffix();

    // Если Эксель
    if (extension == "xlsx")
    {
        if (_reader)
        {
            _reader.reset();
        }

        _reader = std::make_unique<ExcelReader>();
        if (_reader->open(path.toStdString()))
        {
            addMessage("Открыт файл: " + path + "; формат: " + extension);
            emit fileChanged();
        }
        else
        {
            addMessage("Не удалось открыть файл: " + path);
        }
    }
    else
    {
        addMessage("Файлы с форматом: " + extension + " не поддерживается.");
    }
}

QString Generator::getFileName() const
{
    if (_reader)
    {
        return QString::fromStdString(_reader->getFileName());
    }
    return "";
}

QStringList Generator::getSources() const
{
    QStringList result;
    if (_reader)
    {
        auto s = _reader->getSources();
        for (const auto& item : s)
        {
            result.append(QString::fromStdString(item));
        }

        return result;
    }
    return result;
}

void Generator::setSource(const QString& source)
{
    if (_reader)
    {
        if (_reader->setSource(source.toStdString()))
        {
            addMessage("Источник: " + source + " успешно выставлен");
        }
        else
        {
            addMessage("Не удалось выставить источник данных. Попробуйте выбрать ещё раз");
        }
        emit sourceChanged();

        _reader->setCondition("");
        emit conditionChanged();
    }
}

QString Generator::getCondition() const
{
    if (_reader)
    {
        return QString::fromStdString(_reader->getCondition());
    }
    return "";
}

void Generator::setCondition(const QString& condition)
{
    if (_reader)
    {
        if (_reader->setCondition(condition.toStdString()))
        {
            addMessage("Условие: " + condition + " успешно выставлено");
            emit columnsChanged();
        }
        else
        {
            addMessage("Не удалось установить условие - неверный формат");
        };
    }
    else
    {
        addMessage("Не выбран файл. Условие не выставлено");
    }
    emit conditionChanged();
}

QStringList Generator::getColumns()
{
    QStringList result;
    if (_reader)
    {
        auto s = _reader->getColumnNames();
        for (const auto& item : s)
        {
            result.append(QString::fromStdString(item));
        }

        return result;
    }
    return result;
}

QVector<Matching>& Generator::getMatchingRef()
{
    return _matching;
}
