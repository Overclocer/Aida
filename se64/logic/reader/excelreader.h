#ifndef EXCELREADER_H
#define EXCELREADER_H

#include "ireader.h"
#include <OpenXLSX.hpp>

namespace Aida
{
class ExcelReader : public IReader
{
  public:
    ExcelReader();
    ~ExcelReader() override;

    std::string getFileName() const override;

    bool open(const std::string& filePath) override;
    void close() override;

    bool isOpen() const override;

    std::vector<std::string> getSources() const override;
    bool setSource(const std::string& filePath) override;

    std::string getCondition() const override;
    bool setCondition(const std::string& condition) override;

    std::vector<std::string> getColumnNames() override;
    std::map<std::string, std::string> getColumnData() override;

    bool next() override;
    bool back() override;

  private:
    std::string _fileName;
    std::string _wsName;
    std::string _range;
    OpenXLSX::XLDocument _doc;

    uint32_t _headerRow;
    uint32_t _headerFirstCol;
    uint32_t _headerLastCol;
    uint32_t _currentRow;

    std::vector<std::string> _columnsNames;
};
} // namespace Aida

#endif // EXCELREADER_H
