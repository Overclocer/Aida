#ifndef STORAGE_H
#define STORAGE_H

#include "imageprovider.h"
#include "pluginserver.h"

namespace Aida
{
class Storage
{
  public:
    static Storage* instance();
    static void deleteInstance();

    PluginServer& getPluginServer();
    ImageProvider* getImageProvider();

  private:
    explicit Storage();

    static Storage* instance_ptr;

    PluginServer _pluginServer;
    ImageProvider* _imageProvider;
};
} // namespace Figma

#endif // STORAGE_H
