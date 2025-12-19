#ifndef EXCELREADER_H
#define EXCELREADER_H

#include "ireader.h"
#include <OpenXLSX.hpp>

namespace Aida::Reader::Excel
{
class ExcelReader : public Aida::Reader::IReader
{
  public:
    ExcelReader();
    ~ExcelReader() override;

    std::string getFileName();
    void setFilePath(const std::string& fileName);

    std::vector<std::string> getWorkSheetsNames() const;
    bool setWorkSheetName(const std::string& wsName);

    bool setHeadersRange(const std::string& range);

    bool open() override;

    bool isOpen() const override;
    void close() override;

    std::vector<std::string> getHeaderNames() override;
    std::map<std::string, std::string> getData() override;

    bool next() override;
    bool back() override;

  private:
    std::string _filePath;
    std::string _wsName;
    OpenXLSX::XLDocument _doc;

    uint32_t _headerRow;
    uint32_t _headerFirstCol;
    uint32_t _headerLastCol;
};
} // namespace Aida::Reader::Excel

#endif // EXCELREADER_H
