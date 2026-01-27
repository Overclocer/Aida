#ifndef STORAGE_H
#define STORAGE_H

#include "generator.h"

namespace Aida
{
class Storage
{
  public:
    static Storage* instance();
    static void deleteInstance();

    Generator& getGenerator();

  private:
    explicit Storage();

    static Storage* instance_ptr;

    Generator _generator;
};
} // namespace Figma

#endif // STORAGE_H
