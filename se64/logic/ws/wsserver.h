#ifndef WSSERVER_H
#define WSSERVER_H

#include <QObject>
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

  private slots:
    void onNewConnection();
    void onTextMessageReceived(const QString& message);
    void onBinaryMessageReceived(const QByteArray& message);
    void onSocketDisconnected();

  private:
    QWebSocketServer* _server = nullptr;
    QWebSocket* _client = nullptr;
    qint16 _port = 6876;

  signals:
    void clientConnected();
    void clientDisconnected();
};
} // namespace Aida

#endif // WSSERVER_H
