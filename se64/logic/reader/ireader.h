#ifndef IREADER_H
#define IREADER_H

#include <map>
#include <string>
#include <vector>

namespace Aida
{
class IReader
{
  public:
    IReader(const IReader&) = delete;
    IReader& operator=(const IReader&) = delete;
    IReader(IReader&&) = delete;
    IReader& operator=(IReader&&) = delete;

    virtual ~IReader() = default;

    virtual std::string getFileName() const = 0;
    virtual bool open(const std::string& filePath) = 0;
    virtual void close() = 0;

    virtual bool isOpen() const = 0;

    virtual std::vector<std::string> getSources() const = 0;
    virtual bool setSource(const std::string& source) = 0;

    virtual std::string getCondition() const = 0;
    virtual bool setCondition(const std::string& condition) = 0;

    virtual std::vector<std::string> getColumnNames() = 0;
    virtual std::map<std::string, std::string> getColumnData() = 0;

    virtual bool next() = 0;
    virtual bool back() = 0;

  protected:
    IReader() = default;
};
} // namespace Aida

#endif // IREADER_H
