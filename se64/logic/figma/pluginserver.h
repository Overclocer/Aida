#ifndef PLUGINSERVER_H
#define PLUGINSERVER_H

#include <QObject>
#include <QWebSocket>
#include <QWebSocketServer>
#include <optional>

namespace Aida
{
/*!
 * @brief Сервер для общения с плагином Figma.
 */
class PluginServer : public QObject
{
    Q_OBJECT
  public:
    explicit PluginServer(QObject* parent = nullptr);
    ~PluginServer();

    int getPort() const;
    void setPort(const int port);

    std::optional<QString> open();
    void close();
    void sendTextColor(const QString& nodeName, const QString& hexColor);

    bool isOpened() const;
    bool isConnected() const;

  private slots:
    void newConnection();
    void textMessageReceived(const QString& message);
    void binaryMessageReceived(const QByteArray& message);
    void socketDisconnected();

  private:
    int _port = 6876;

    QWebSocketServer* _pluginServer = nullptr;
    QWebSocket* _pluginClient = nullptr;
  signals:
    void clientConnected();
    void clientDisconnected();
};
} // namespace Aida
#endif // PLUGINSERVER_H
