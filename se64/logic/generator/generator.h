#ifndef GENERATOR_H
#define GENERATOR_H

#include <QObject>

#include "ireader.h"
#include "matching.h"
#include "wsserver.h"
#include <mutex>

#include <QImage>

namespace Aida
{
/*!
 * @brief Точка входа в генерацию.
 */
class Generator : public QObject
{
    Q_OBJECT
  public:
    enum TypeFileNameToSave
    {
        DataTime = 0x01,
        ColumnData = 0x02,
    };

    explicit Generator(QObject* parent = nullptr);

    void addMessage(const QString& msg);
    QString getLastMessage();

    bool getLock() const;
    void setLock(const bool lock, const int prior);

    void restartServer();
    void clientConnected();
    void clientDisconnected();

    void taskStarted(const WSServer::TaskMessage& task);
    void taskFinished(const WSServer::TaskMessageResponse& response);
    void tasksEnd();

    void handlerRequestPage(const QVector<QByteArray>& page);
    void handlerRequestNodes(const QVector<QByteArray>& nodes);
    void handlerSendText(const QVector<QByteArray>& result);
    void handlerSendImg(const QVector<QByteArray>& result);

    void resetImage();
    bool next();
    void back();
    void save();
    void startAutoGenerate();

    QStringList getNodes();

    void openFile(const QString& file);
    QString getFileName() const;

    QStringList getSources() const;
    void setSource(const QString& source);

    QString getCondition() const;
    void setCondition(const QString& condition);

    QStringList getColumns();

    QVector<Matching>& getMatchingRef();

    QString getPathToSave() const;
    void setPathToSave(const QString& path);

    QString getTypeToSave() const;
    void setTypeToSave(const QString& type);

    TypeFileNameToSave getTypeFileNameToSave() const;
    void setTypeFileNameToSave(const TypeFileNameToSave& type);

  private:
    void generate();

    WSServer _server;
    QStringList _nodes;

    QString _lastMessage;
    QString _message;
    std::mutex _messageMutex;

    std::unique_ptr<IReader> _reader;
    QVector<Matching> _matching;

    QString _pathToSave;
    QString _typeToSave{".png"};
    TypeFileNameToSave _typeFileNameToSave{TypeFileNameToSave::DataTime};

    QImage _lastImage;

    bool _lock = false;
    int _lockPrior = 0;
    bool _isAutoGenerate = false;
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
