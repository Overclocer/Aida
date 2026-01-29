#ifndef WSSERVER_H
#define WSSERVER_H

#include <QObject>
#include <QQueue>
#include <QTimer>
#include <QWebSocket>
#include <QWebSocketServer>
#include <mutex>
#include <optional>

namespace Aida
{
/*!
 * @brief Веб-сокет сервер
 * Точка общения с плагином.
 */
class WSServer : public QObject
{
    Q_OBJECT
  public:
    explicit WSServer(QObject* parent = nullptr);
    ~WSServer();
    /*!
     * @brief Типы сообщений.
     * Между плагином и сервером
     */
    enum class TypeMessage : uint8_t
    {
        Empty = 0x00,        // Какая-то хуйня
        RequestPage = 0x01,  // Получить текущую активную страницу
        RequestNodes = 0x02, // Получить список нод с активной страницы
        SendText = 0x03,     // Отправить текст
        SendImg = 0x04,      // Отправить картинку
    };
    /*!
     * @brief Типы сообщений ответов от плагина.
     */
    enum class TaskMessageResponseStatus : uint8_t
    {
        Ok = 0x00,      // Всё ок
        Timeout = 0x01, // Таймаут на ответ от плагина
    };
    /*!
     * @brief Задача.
     * Есть очередь задач для последовательного выполнения на стороне логики и плагина.
     * Задача - сообщение с типом, периодом таймаута и данными.
     */
    struct TaskMessage
    {
        WSServer::TypeMessage _type = WSServer::TypeMessage::Empty;
        uint32_t _timeTimeoutMs = 0;
        QVector<QByteArray> _data;
    };
    /*!
     * @brief Ответ задачи.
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
     * @note ThreadSafe функция.
     */
    bool addTask(WSServer::TaskMessage task);
    /*!
     * @brief Запустить выполнение задач.
     */
    bool execTasks();

  private slots:
    /*!
     * @brief Новое соединение
     */
    void onNewConnection();
    /*!
     * @brief Текстовое сообщение прилетело
     */
    void onTextMessageReceived(const QString& message);
    /*!
     * @brief В бинаре сообщение прилетело
     */
    void onBinaryMessageReceived(const QByteArray& message);
    /*!
     * @brief Отключился клиент
     */
    void onSocketDisconnected();
    /*!
     * @brief Таймаут на задачу.
     */
    void onTimeout();

  private:
    /*!
     * @brief Декодирование байтового массива с учетом разделителей и экранирование
     * @param bytes
     */
    QVector<QByteArray> decode(const QByteArray& bytes);
    /*!
     * @brief Кодирование байтового массива с учетом разделителей и экранирование
     * @param elements
     */
    QByteArray encode(const QVector<QByteArray>& elements);
    /*!
     * @brief Символ разделителя.
     * Общение с плагином: запрос-ответ.
     * Для некоторых сообщений помимо типо необходимо передавать аргументы.
     * Аргументы делятся по Delimiter.
     */
    const char Delimiter = char(0xFF);
    /*!
     * @brief Байт экранирование для Delimiter.
     */
    const char Esc = char(0xFE);
    /*!
     * @brief Сервер
     */
    QWebSocketServer* _server = nullptr;
    /*!
     * @brief Плагин
     */
    QWebSocket* _client = nullptr;
    /*!
     * @brief Порт
     */
    qint16 _port = 6876;
    /*!
     * @brief Очередь задач
     */
    QQueue<TaskMessage> _tasks;
    /*!
     * @brief Мьютекс на очередь
     */
    std::mutex _tasksMutex;
    /*!
     * @brief Последняя задача на выполнении
     */
    TaskMessage _lastTask;
    /*!
     * @brief Таймер
     */
    QTimer _timer;

  signals:
    /*!
     * @brief Плагин подключился
     */
    void clientConnected();
    /*!
     * @brief Плагин отключился
     */
    void clientDisconnected();
    /*!
     * @brief Задача началась
     * @param task
     */
    void taskStarted(const TaskMessage& task);
    /*!
     * @brief Задача закончена
     * @param response
     */
    void taskFinished(const TaskMessageResponse& response);
    /*!
     * @brief Все задачи закончены
     */
    void tasksEnd();
};
} // namespace Aida

#endif // WSSERVER_H
