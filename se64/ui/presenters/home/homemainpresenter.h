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
    Q_PROPERTY(QStringList statusList READ getStatusList CONSTANT)
    Q_PROPERTY(bool lock READ getLock NOTIFY lockChanged)

  public:
    explicit HomeMainPresenter(Generator& generator, ImageProvider* imgProvider, QObject* parent = nullptr);

    Q_INVOKABLE QString getLastMessage() const;
    Q_INVOKABLE QStringList getStatusList() const;

    Q_INVOKABLE void restartServer();
    Q_INVOKABLE void resetImage();
    Q_INVOKABLE bool getLock();

  private:
    Generator& _generator;
    ImageProvider* _imgProvider;

    QStringList _statusList;

  private slots:
    void newMessageReceived();
    void pageReceived(const QImage& image);
  signals:
    void lastMessageChanged();
    void lockChanged();
    void pageChanged();
};
} // namespace Aida

#endif // HOMEMAINPRESENTER_H
