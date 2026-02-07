#include "generator.h"

#include "excelreader.h"
#include <QDir>
#include <QImage>
#include <QQueue>
#include <QtConcurrent/QtConcurrent>
#include <algorithm>

using namespace Aida;

Generator::Generator(QObject* parent) : QObject{parent}
{
    connect(&_server, &WSServer::clientConnected, this, &Generator::clientConnected);
    connect(&_server, &WSServer::clientDisconnected, this, &Generator::clientDisconnected);
    connect(&_server, &WSServer::taskStarted, this, &Generator::taskStarted);
    connect(&_server, &WSServer::taskFinished, this, &Generator::taskFinished);
    connect(&_server, &WSServer::tasksEnd, this, &Generator::tasksEnd);

    restartServer();

    // Путь к папке запуска приложения
    QString appDir = QCoreApplication::applicationDirPath();

    // Папка "img"
    QDir dir(appDir + "/img");
    if (!dir.exists())
    {
        dir.mkpath(".");
    }

    _pathToSave = dir.path();
}

void Generator::addMessage(const QString& msg)
{
    {
        std::lock_guard<std::mutex> lock(_messageMutex);
        _lastMessage = "[" + QDateTime::currentDateTime().toString("HH:mm:ss") + "]: " + msg;
    }
    QMetaObject::invokeMethod(
        this,
        [this]() {
            std::lock_guard<std::mutex> lock(_messageMutex);
            _message = _lastMessage;
            emit lastMessageChanged();
        },
        Qt::AutoConnection);
}

QString Generator::getLastMessage()
{
    return _message;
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
    if (lock == false)
    {
        _lockPrior = 0;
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
        addMessage("Сервер запущен");
    }
}

void Generator::clientConnected()
{
    addMessage("Плагин подключен");

    setLock(true, 10);
    _server.addTask({._type = WSServer::TypeMessage::RequestPage, ._timeTimeoutMs = 10000});
    _server.addTask({._type = WSServer::TypeMessage::RequestNodes, ._timeTimeoutMs = 3000});
    _server.execTasks();
}

void Generator::clientDisconnected()
{
    addMessage("Плагин отключен");
}

void Generator::taskStarted(const WSServer::TaskMessage& task)
{
    switch (task._type)
    {
    case WSServer::TypeMessage::RequestPage:
        addMessage("Запрос текущей страницы с плагина...");
        break;
    case WSServer::TypeMessage::RequestNodes:
        addMessage("Запрос списка нод с текушей страницы с плагина...");
        break;
    case WSServer::TypeMessage::SendText:
        addMessage("Отправка текста в плагин ...");
        break;
    case WSServer::TypeMessage::SendImg:
        addMessage("Отправка изображения в плагин ...");
        break;
    default:
        break;
    }
}

void Generator::taskFinished(const WSServer::TaskMessageResponse& response)
{
    if (response._status == WSServer::TaskMessageResponseStatus::Timeout)
    {
        addMessage("Последняя задача отменена - таймаут");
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
    case WSServer::TypeMessage::SendText:
        addMessage("Результат вставки текста получен, обработка...");
        handlerSendText(response._data);
        break;
    case WSServer::TypeMessage::SendImg:
        addMessage("Результат вставки изображения получен, обработка...");
        handlerSendImg(response._data);
        break;
    default:
        break;
    }
}

void Generator::tasksEnd()
{
    setLock(false, 10);
    if (_isAutoGenerate)
    {
        save();
    }
    else
    {
        addMessage("Все задачи выполнены");
    }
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
            QMetaObject::invokeMethod(
                self,
                [self]() {
                    if (!self)
                    {
                        return;
                    }
                    self->setLock(false, 11);
                    self->addMessage("Не получилось декодировать текущую страницу");
                },
                Qt::QueuedConnection);
            return;
        }

        QMetaObject::invokeMethod(
            self,
            [self, img]() {
                if (!self)
                {
                    return;
                }
                self->pageReceived(img);
                self->_lastImage = img;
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

void Generator::handlerSendText(const QVector<QByteArray>& result)
{
    if (result.size() != 1)
    {
        addMessage("Ошибка получения ответа о вставке текста");
    }
    else
    {
        addMessage(QString::fromUtf8(result.at(0)));
    }
}

void Generator::handlerSendImg(const QVector<QByteArray>& result)
{
    if (result.size() != 1)
    {
        addMessage("Ошибка получения ответа о вставке изображения");
    }
    else
    {
        addMessage(QString::fromUtf8(result.at(0)));
    }
}

void Generator::resetImage()
{
    setLock(true, 10);
    _server.addTask({._type = WSServer::TypeMessage::RequestPage, ._timeTimeoutMs = 10000});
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

QString Generator::getPathToSave() const
{
    return _pathToSave;
}

void Generator::setPathToSave(const QString& path)
{
    _pathToSave = path;
}

QString Generator::getTypeToSave() const
{
    return _typeToSave;
}

void Generator::setTypeToSave(const QString& path)
{
    _typeToSave = path;
}

Generator::TypeFileNameToSave Generator::getTypeFileNameToSave() const
{
    return _typeFileNameToSave;
}

void Generator::setTypeFileNameToSave(const Generator::TypeFileNameToSave& type)
{
    _typeFileNameToSave = type;
}

bool Generator::next()
{
    if (_reader->next())
    {
        addMessage("Следующие данные загружены...");
        generate();
        return true;
    }
    else
    {
        addMessage("Следующие данные закончились");
        return false;
    }
}

void Generator::back()
{
    if (_reader->back())
    {
        addMessage("Предыдущие данные загружены...");
        generate();
    }
    else
    {
        addMessage("Предыдущих данных нет");
    }
}

void Generator::save()
{
    setLock(true, 11);

    QPointer<Generator> self = this;

    auto pathToSave = _pathToSave;
    auto typeToSave = _typeToSave;
    auto typeFileNameToSave = _typeFileNameToSave;

    QtConcurrent::run([self, pathToSave, typeToSave, typeFileNameToSave, i = _lastImage]() {
        if (!self)
        {
            return;
        }

        if (typeFileNameToSave == Generator::TypeFileNameToSave::DataTime)
        {
            QString timestamp = QDateTime::currentDateTime().toString("yyyyMMdd_HHmmss");
            QString filePath = pathToSave + "/" + timestamp + typeToSave;
            QString format = typeToSave;
            format.remove('.');
            format = format.toUpper();

            if (!i.save(filePath, format.toUtf8().constData()))
            {
                qWarning() << "Не удалось сохранить изображение в" << filePath;
            }
            else
            {
                qDebug() << "Изображение сохранено в" << filePath;
            }
        }

        QMetaObject::invokeMethod(
            self,
            [self]() {
                if (!self)
                {
                    return;
                }
                self->setLock(false, 11);
                self->addMessage("Сохранено");

                if (self->_isAutoGenerate)
                {
                    self->next();
                }
            },
            Qt::QueuedConnection);
    });
}

void Generator::startAutoGenerate()
{
    _isAutoGenerate = true;
}

void Generator::generate()
{
    setLock(true, 10);

    auto cn = _reader->getColumnNames();
    auto cd = _reader->getColumnData();
    auto matching = _matching;

    addMessage("Генерация начата...");

    QPointer<Generator> self = this;

    QtConcurrent::run([cn, cd, self]() {
        if (!self)
        {
            return;
        }

        for (const auto& m : self->_matching)
        {
            if (std::find(cn.begin(), cn.end(), m._column) != cn.end())
            {
                if (cd.contains(m._column.toStdString()))
                {
                    if (m._type == Matching::Type::Text)
                    {
                        auto l = m._layer;
                        auto d = cd.at(m._column.toStdString());

                        QVector<QByteArray> payload;
                        payload.append(QByteArray());
                        payload[0].append(l.toUtf8());
                        payload.append(QByteArray());
                        payload[1].append(QString::fromStdString(d).toUtf8());

                        WSServer::TaskMessage task{._type = WSServer::TypeMessage::SendText, ._timeTimeoutMs = 3000, ._data = payload};
                        self->_server.addTask(task);
                    }
                    else if (m._type == Matching::Type::Image)
                    {
                        auto l = m._layer;
                        auto d = cd.at(m._column.toStdString());
                        auto a = m._addition;

                        QImage img;
                        img.load(QString::fromStdString(d));

                        if (img.isNull())
                        {
                            auto msg = "Не найдено изображение: " + QString::fromStdString(d);
                            self->addMessage(msg);
                        }
                        else
                        {
                            if (img.size().height() > 3999 || img.size().width() > 3999)
                            {
                                img = img.scaled(650, 650, Qt::KeepAspectRatio, Qt::SmoothTransformation);
                            }

                            QByteArray imgBytes;
                            QBuffer buffer(&imgBytes);
                            buffer.open(QIODevice::WriteOnly);
                            img.save(&buffer, "PNG", 65);

                            QVector<QByteArray> payload;
                            payload.append(QByteArray());
                            payload[0].append(l.toUtf8());
                            payload.append(QByteArray());
                            payload[1].append(imgBytes);
                            payload.append(QByteArray());

                            if (a.isEmpty())
                            {
                                payload[2].append(QString("FILL").toUtf8());
                            }
                            else
                            {
                                payload[2].append(a.toUtf8());
                            }

                            WSServer::TaskMessage task{._type = WSServer::TypeMessage::SendImg, ._timeTimeoutMs = 10000, ._data = payload};

                            self->_server.addTask(task);
                        }
                    }
                }
                else
                {
                    auto msg = "Не найдена колонка данных: " + m._column;
                    self->addMessage(msg);
                }
            }
            else
            {
                auto msg = "Не найден заголовок данных: " + m._column;
                self->addMessage(msg);
            }
        }
    }).then([self]() {
        QMetaObject::invokeMethod(
            self,
            [self]() {
                if (!self)
                {
                    return;
                }

                self->addMessage("Генерация отправлена...");
                self->resetImage();
            },
            Qt::QueuedConnection);
    });
}
