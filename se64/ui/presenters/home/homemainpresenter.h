#ifndef HOMEMAINPRESENTER_H
#define HOMEMAINPRESENTER_H

#include <QObject>
#include <QQmlEngine>

#include "generator.h"

namespace Aida
{
class HomeMainPresenter : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_UNCREATABLE("Use PresentersFactory.")

    Q_PROPERTY(QString lastMessage READ getLastMessage NOTIFY lastMessageChanged)
    Q_PROPERTY(QStringList statusList READ getStatusList CONSTANT)

  public:
    explicit HomeMainPresenter(Generator& generator, QObject* parent = nullptr);

    Q_INVOKABLE QString getLastMessage() const;
    Q_INVOKABLE QStringList getStatusList() const;

    Q_INVOKABLE void restartServer();

  private:
    Generator& _generator;
    QStringList _statusList;

  private slots:
    void newMessageReceived();

  signals:
    void lastMessageChanged();
};
} // namespace Aida

#endif // HOMEMAINPRESENTER_H
