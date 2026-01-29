#ifndef GENERATOR_H
#define GENERATOR_H

#include <QObject>

#include "ireader.h"
#include "matching.h"
#include "wsserver.h"
#include <mutex>

namespace Aida
{
/*!
 * @brief Точка входа в генерацию.
 */
class Generator : public QObject
{
    Q_OBJECT
  public:  
    explicit Generator(QObject* parent = nullptr);
    /// _________________Common_________________ ///
    /*!
     * @brief Добавить сообщение в журнал событий.
     */
    void addMessage(const QString& msg);
    /*!
     * @brief Получить последнее сообщение из журнала событий
     */
    QString getLastMessage();
    /*!
     * @brief Получить статус блокировки UI
     */
    bool getLock() const;
    /*!
     * @brief Установить блокировку UI
     */
    void setLock(const bool lock, const int prior);
    /// _________________Server_________________ ///
    /*!
     * @brief Перезапустить сервер
     */
    void restartServer();
    /*!
     * @brief Плагин подключен
     */
    void clientConnected();
    /*!
     * @brief Плагин отключен
     */
    void clientDisconnected();

    void taskStarted(const WSServer::TaskMessage& task);
    void taskFinished(const WSServer::TaskMessageResponse& response);
    void tasksEnd();

    void handlerRequestPage(const QVector<QByteArray>& page);
    void handlerRequestNodes(const QVector<QByteArray>& nodes);
    void handlerSendText(const QVector<QByteArray>& result);
    void handlerSendImg(const QVector<QByteArray>& result);

    void resetImage();

    QStringList getNodes();
    /// _________________Reader_________________ ///
    /*!
     * @brief Открыть исходный файл.
     */
    void openFile(const QString& file);
    /*!
     * @brief Имя исходного файла
     */
    QString getFileName() const;
    /*!
     * @brief Источник исходного файла
     * Таблица - для БД, Лист - Excel
     */
    QStringList getSources() const;
    /*!
     * @brief Установить источник
     */
    void setSource(const QString& source);
    /*!
     * @brief Получить условие получения данных
     */
    QString getCondition() const;
    /*!
     * @brief Установить условие получения данных.
     */
    void setCondition(const QString& condition);
    /*!
     * @brief Получить колонки данных.
     */
    QStringList getColumns();
    /// _________________Matching_________________ ///
    /*!
     * @brief Получить ссылку на соотнесения
     */
    QVector<Matching>& getMatchingRef();
    /// _________________Generate_________________ ///
    void next();
    void back();
    void save();

  private:
    /// _________________Generate_________________ ///
    void generate();

    WSServer _server;
    QString _lastMessage;
    QString _message;
    std::mutex _messageMutex;
    std::unique_ptr<IReader> _reader;
    QVector<Matching> _matching;
    QStringList _nodes;

    bool _lock = false;
    int _lockPrior = 0;
  signals:
    void lastMessageChanged();
    void fileChanged();
    void conditionChanged();
    void sourceChanged();
    void columnsChanged();
    void lockChanged();
    void pageReceived(const QImage& page);
    void nodesChanged();
};
} // namespace Aida
#endif // GENERATOR_H
