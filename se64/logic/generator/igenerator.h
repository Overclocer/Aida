#ifndef IGENERATOR_H
#define IGENERATOR_H

class IGenerator
{
  public:
    IGenerator(const IGenerator&) = delete;
    IGenerator& operator=(const IGenerator&) = delete;
    IGenerator(IGenerator&&) = delete;
    IGenerator& operator=(IGenerator&&) = delete;

    virtual ~IGenerator() = default;

    virtual bool open() = 0;
    virtual bool isOpen() const = 0;

    virtual void close() = 0;

    // virtual std::vector<std::string> getHeaderNames() = 0;
    // virtual std::map<std::string, std::string> getData() = 0;
    // virtual bool next() = 0;
    // virtual bool back() = 0;

  protected:
    IGenerator() = default;
};

#endif // IGENERATOR_H
