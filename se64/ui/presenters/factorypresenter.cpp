#include "factorypresenter.h"
#include "storage.h"

using namespace Aida;

FactoryPresenter::FactoryPresenter(QObject* parent) : QObject{parent}
{
}

const HomeMainPresenter* FactoryPresenter::createHomeMainPresenter(QObject* qmlParent)
{
    return new HomeMainPresenter(Storage::instance()->getPluginServer(), Storage::instance()->getImageProvider(), qmlParent);
}
