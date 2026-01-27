#include "homemainpresenter.h"

using namespace Aida;

HomeMainPresenter::HomeMainPresenter(Generator& generator, QObject* parent) : _generator(generator), QObject{parent}
{
    connect(&_generator, &Generator::lastMessageChanged, this, &HomeMainPresenter::lastMessageChanged);
    connect(&_generator, &Generator::lastMessageChanged, this, &HomeMainPresenter::newMessageReceived);
}

QString HomeMainPresenter::getLastMessage() const
{
    return _generator.getLastMessage();
}

QStringList HomeMainPresenter::getStatusList() const
{
    return _statusList;
}

void HomeMainPresenter::newMessageReceived()
{
    _statusList.append(_generator.getLastMessage());
}

void HomeMainPresenter::restartServer()
{
    _generator.restartServer();
}
