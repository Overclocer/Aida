#ifndef STORAGE_H
#define STORAGE_H

#include "generator.h"
#include "imageprovider.h"

namespace Aida
{
class Storage
{
  public:
    static Storage* instance();
    static void deleteInstance();

    Generator& getGenerator();
    ImageProvider* getImageProvider();

  private:
    explicit Storage();

    static Storage* instance_ptr;

    Generator _generator;
    ImageProvider* _imageProvider;
};
} // namespace Figma

#endif // STORAGE_H
