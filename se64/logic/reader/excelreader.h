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

    /*!
     * @brief Установить имя эксель файла для работы с ним
     */
    void setFileName(const std::string& fileName);

    /*!
     * @brief Получить имена всех страниц эксель книги.
     */
    std::vector<std::string> getWorkSheetsName() const;

    /*!
     * @brief Установить имя рабочей эксель страницы.
     * В рамках этой страницы будут проводится все операции.
     */
    bool setWorkSheetName(const std::string& wsName);

    /*!
     * @brief Установить имя рабочей эксель страницы.
     * В рамках этой страницы будут проводится все операции.
     */
    bool setHeadersRange(const std::string& range);

    /*!
     * @brief Открыть эксель файл на чтение.
     * @warning Обязательно перед открытием установить имя файла!
     */
    bool open() override;

    bool isOpen() const override;
    void close() override;

    std::vector<std::string> getHeaderNames() override;
    std::map<std::string, std::string> getData() override;

    bool next() override;
    bool back() override;

  private:
    std::string _fileName;
    std::string _wsName;
    OpenXLSX::XLDocument _doc;

    uint32_t _headerRow;
    uint32_t _headerFirstCol;
    uint32_t _headerLastCol;
};
} // namespace Aida::Reader::Excel

#endif // EXCELREADER_H
