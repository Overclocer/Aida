#include "storage.h"

using namespace Aida;

Storage* Storage::instance_ptr = nullptr;

Storage* Storage::instance()
{
    if (instance_ptr == nullptr)
    {
        instance_ptr = new Storage();
    }
    return instance_ptr;
};

Storage::Storage()
{
    _imageProvider = new ImageProvider();
}

void Storage::deleteInstance()
{
    delete instance_ptr;
    instance_ptr = nullptr;
}

PluginServer& Storage::getPluginServer()
{
    return _pluginServer;
}

ImageProvider* Storage::getImageProvider()
{
    return _imageProvider;
}
