#ifndef FACTORYPRESENTER_H
#define FACTORYPRESENTER_H

#include <QObject>
#include <qqmlintegration.h>

#include "homemainpresenter.h"
#include "matchingmainpresenter.h"
#include "saveformatmainpresenter.h"
#include "sourcedatamainpresenter.h"

namespace Aida
{
class FactoryPresenter : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON
    QML_UNCREATABLE("For what you want create?")

  public:
    explicit FactoryPresenter(QObject* parent = nullptr);

    Q_INVOKABLE static const HomeMainPresenter* createHomeMainPresenter(QObject* qmlParent);
    Q_INVOKABLE static const SourceDataMainPresenter* createSourceDataMainPresenter(QObject* qmlParent);
    Q_INVOKABLE static const MatchingMainPresenter* createMatchingMainPresenter(QObject* qmlParent);
    Q_INVOKABLE static const SaveFormatMainPresenter* createSaveFormatMainPresenter(QObject* qmlParent);
  signals:
};
} // namespace Aida

#endif // FACTORYPRESENTER_H
