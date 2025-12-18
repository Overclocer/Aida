#ifndef IREADER_H
#define IREADER_H

#include <map>
#include <string>
#include <vector>

/*!
 * @brief The IReader class
 * Интерфейс мехназима извлечения исходных данных для генератора контента.
 */
namespace Aida::Reader
{
class IReader
{
  public:
    IReader(const IReader&) = delete;
    IReader& operator=(const IReader&) = delete;
    IReader(IReader&&) = delete;
    IReader& operator=(IReader&&) = delete;

    virtual ~IReader() = default;

    virtual bool open() = 0;
    virtual bool isOpen() const = 0;

    virtual void close() = 0;

    virtual std::vector<std::string> getHeaderNames() = 0;
    virtual std::map<std::string, std::string> getData() = 0;
    virtual bool next() = 0;
    virtual bool back() = 0;

  protected:
    IReader() = default;
};
} // namespace Aida::Reader

#endif // IREADER_H
