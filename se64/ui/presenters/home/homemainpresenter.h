#ifndef HOMEMAINPRESENTER_H
#define HOMEMAINPRESENTER_H

#include <QObject>
#include <QQmlEngine>

#include "generator.h"
#include "imageprovider.h"

namespace Aida
{
class HomeMainPresenter : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_UNCREATABLE("Use PresentersFactory.")

    Q_PROPERTY(QString lastMessage READ getLastMessage NOTIFY lastMessageChanged)
    Q_PROPERTY(QStringList messages READ getMessages NOTIFY lastMessageChanged)
    Q_PROPERTY(bool lock READ getLock NOTIFY lockChanged)

  public:
    explicit HomeMainPresenter(Generator& generator, ImageProvider* imgProvider, QObject* parent = nullptr);

    Q_INVOKABLE QString getLastMessage();
    Q_INVOKABLE QStringList getMessages();

    Q_INVOKABLE void restartServer();
    Q_INVOKABLE void resetImage();
    Q_INVOKABLE bool getLock();

    Q_INVOKABLE void next();
    Q_INVOKABLE void back();

    Q_INVOKABLE void save();

    Q_INVOKABLE void startAutoGenerate();

  private:
    Generator& _generator;
    ImageProvider* _imgProvider;
    QStringList _messages;
  private slots:
    void lastMessageUpdated();
    void pageReceived(const QImage& image);
  signals:
    void lastMessageChanged();
    void lockChanged();
    void pageChanged();
};
} // namespace Aida

#endif // HOMEMAINPRESENTER_H
