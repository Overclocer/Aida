#ifndef WSSERVER_H
#define WSSERVER_H

#include <QObject>
#include <QQueue>
#include <QTimer>
#include <QWebSocket>
#include <QWebSocketServer>
#include <optional>

namespace Aida
{
/*!
 * @brief Веб-сокет сервер
 */
class WSServer : public QObject
{
    Q_OBJECT
  public:
    explicit WSServer(QObject* parent = nullptr);
    ~WSServer();

    /*!
     * @brief Типы сообщений.
     */
    enum class TypeMessage : uint8_t
    {
        Empty = 0x00,
        RequestPage = 0x01,
        RequestNodes = 0x02,
    };

    enum class TaskMessageResponseStatus : uint8_t
    {
        Ok = 0x00,
        Timeout = 0x01,
    };

    /*!
     * @brief Задача для плагина.
     */
    struct TaskMessage
    {
        WSServer::TypeMessage _type = WSServer::TypeMessage::Empty;
        uint32_t _timeTimeoutMs = 0;
        QVector<QByteArray> _data;
    };

    /*!
     * @brief Ответ с задача для плагина.
     */
    struct TaskMessageResponse
    {
        WSServer::TypeMessage _type = WSServer::TypeMessage::Empty;
        WSServer::TaskMessageResponseStatus _status = WSServer::TaskMessageResponseStatus::Ok;
        QVector<QByteArray> _data;
    };

    /*!
     * @brief Запустить сервер
     * @return QString - текст ошибки, nullopt - всё ок
     */
    std::optional<QString> open();

    /*!
     * @brief Остановить сервер
     */
    void close();

    /*!
     * @brief Запущен ли сервер
     */
    bool isOpened() const;

    /*!
     * @brief Подключен ли клиент
     */
    bool isConnected() const;

    /*!
     * @brief Добавить задачу в очередь.
     */
    bool addTask(WSServer::TaskMessage task);

    bool execTasks();

  private slots:
    void onNewConnection();
    void onTextMessageReceived(const QString& message);
    void onBinaryMessageReceived(const QByteArray& message);
    void onSocketDisconnected();

    void onTimeout();

  private:
    QVector<QByteArray> decode(const QByteArray& bytes);
    QByteArray encode(const QVector<QByteArray>& elements);
    const char Delimiter = char(0xFF);
    const char Esc = char(0xFE);

    QWebSocketServer* _server = nullptr;
    QWebSocket* _client = nullptr;
    qint16 _port = 6876;
    QQueue<TaskMessage> _tasks;
    TaskMessage _lastTask;
    QTimer _timer;

  signals:
    void clientConnected();
    void clientDisconnected();

    void taskStarted(const TaskMessage& task);
    void taskFinished(const TaskMessageResponse& response);
    void tasksEnd();
};
} // namespace Aida

#endif // WSSERVER_H
