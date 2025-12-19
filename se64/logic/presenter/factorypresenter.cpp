#include "factorypresenter.h"

#include "storage.h"

FactoryPresenter::FactoryPresenter(QObject* parent) : QObject{parent}
{
}

const PExcel* FactoryPresenter::createExcel(QObject* qmlParent)
{
    return new PExcel(Storage::instance()->getExcelReader(), qmlParent);
}

const PExcelMathcing* FactoryPresenter::createExcelMatching(QObject* qmlParent)
{
    return new PExcelMathcing(Storage::instance()->getExcelReader(), qmlParent);
}
