#include "factorypresenter.h"
#include "storage.h"

using namespace Aida;

FactoryPresenter::FactoryPresenter(QObject* parent) : QObject{parent}
{
}

const HomeMainPresenter* FactoryPresenter::createHomeMainPresenter(QObject* qmlParent)
{
    return new HomeMainPresenter(Storage::instance()->getGenerator(), Storage::instance()->getImageProvider(), qmlParent);
}

const SourceDataMainPresenter* FactoryPresenter::createSourceDataMainPresenter(QObject* qmlParent)
{
    return new SourceDataMainPresenter(Storage::instance()->getGenerator(), qmlParent);
}

const MatchingMainPresenter* FactoryPresenter::createMatchingMainPresenter(QObject* qmlParent)
{
    return new MatchingMainPresenter(Storage::instance()->getGenerator(), qmlParent);
}

const SaveFormatMainPresenter* FactoryPresenter::createSaveFormatMainPresenter(QObject* qmlParent)
{
    return new SaveFormatMainPresenter(Storage::instance()->getGenerator(), qmlParent);
}
