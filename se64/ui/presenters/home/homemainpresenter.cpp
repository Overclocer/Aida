#include "homemainpresenter.h"

using namespace Aida;

HomeMainPresenter::HomeMainPresenter(PluginServer& pluginServer, ImageProvider* imgProvider, QObject* parent)
    : _pluginServer(pluginServer), _imgProvider(imgProvider), QObject{parent}
{
}

void HomeMainPresenter::openServer()
{
    auto result = _pluginServer.open();
    if (result.has_value())
    {
        ;
    }
    else
    {
        ;
    }
}

void HomeMainPresenter::restartServer()
{
}

void HomeMainPresenter::save()
{
}

void HomeMainPresenter::back()
{
}

void HomeMainPresenter::regenerate()
{
}

void HomeMainPresenter::next()
{
}

void HomeMainPresenter::autoGenerate()
{
}

void HomeMainPresenter::setTextColor(const QString& nodeName, const QString& hexColor)
{
    _pluginServer.sendTextColor(nodeName, hexColor);
}
