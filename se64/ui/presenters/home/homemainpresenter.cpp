#include "homemainpresenter.h"

using namespace Aida;

HomeMainPresenter::HomeMainPresenter(Generator& generator, ImageProvider* imgProvider, QObject* parent) : _generator(generator), _imgProvider(imgProvider), QObject{parent}
{
    connect(&_generator, &Generator::lastMessageChanged, this, &HomeMainPresenter::lastMessageChanged);
    connect(&_generator, &Generator::lastMessageChanged, this, &HomeMainPresenter::newMessageReceived);

    connect(&_generator, &Generator::lockChanged, this, &HomeMainPresenter::lockChanged);

    connect(&_generator, &Generator::pageReceived, this, &HomeMainPresenter::pageReceived);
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

void HomeMainPresenter::resetImage()
{
    _generator.resetImage();
}

bool HomeMainPresenter::getLock()
{
    return _generator.getLock();
}

void HomeMainPresenter::pageReceived(const QImage& image)
{
    _imgProvider->setImage(image);
    emit pageChanged();
}
