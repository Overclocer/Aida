#ifndef FACTORYPRESENTER_H
#define FACTORYPRESENTER_H

#include <QObject>
#include <qqmlintegration.h>

#include "pexcel.h"
#include "pexcelmathcing.h"

class FactoryPresenter : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON
    QML_UNCREATABLE("What?")

  public:
    explicit FactoryPresenter(QObject* parent = nullptr);

    Q_INVOKABLE static const PExcel* createExcel(QObject* qmlParent);
    Q_INVOKABLE static const PExcelMathcing* createExcelMatching(QObject* qmlParent);
};

#endif // FACTORYPRESENTER_H
