#include "generator.h"

#include "excelreader.h"
#include <QDir>

using namespace Aida;

Generator::Generator(QObject* parent) : QObject{parent}
{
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
