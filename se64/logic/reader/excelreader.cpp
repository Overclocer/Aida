#include "excelreader.h"

#include <QDebug>
#include <filesystem>

using namespace Aida::Reader::Excel;

ExcelReader::ExcelReader() : IReader()
{
}

ExcelReader::~ExcelReader()
{
    if (_doc.isOpen())
    {
        close();
    };
}

std::vector<std::string> ExcelReader::getWorkSheetsNames() const
{
    std::vector<std::string> result = {};

    if (_doc.isOpen())
    {
        result = std::move(_doc.workbook().worksheetNames());
    }
    return result;
}

std::string ExcelReader::getFileName()
{
    std::string filename = std::filesystem::path(_filePath).filename().string();
    return filename;
}

void ExcelReader::setFilePath(const std::string& filepath)
{
    _filePath = filepath;
}

bool ExcelReader::setWorkSheetName(const std::string& wsName)
{
    if (_doc.isOpen())
    {
        if (_doc.workbook().sheetExists(wsName))
        {
            _wsName = wsName;
            return true;
        }
    }
    return false;
}

bool ExcelReader::setHeadersRange(const std::string& range)
{
    if (_doc.isOpen())
    {
        if (_doc.workbook().sheetExists(_wsName))
        {
            auto ws = _doc.workbook().worksheet(_wsName);
            const OpenXLSX::XLCellRange headerRange = ws.range(range);

            _headerRow = headerRange.topLeft().row();
            _headerFirstCol = headerRange.topLeft().column();
            _headerLastCol = headerRange.bottomRight().column();
        }
    }
    return false;
}

bool ExcelReader::open()
{
    try
    {
        _doc.open(_filePath);
    }
    catch (...)
    {
        return false;
    }
    return _doc.isOpen();
}

bool ExcelReader::isOpen() const
{
    if (_doc.isOpen())
    {
        return true;
    }
    else
    {
        return false;
    }
}

void ExcelReader::close()
{
    _doc.close();
    _filePath = "";
}

std::vector<std::string> ExcelReader::getHeaderNames()
{
    std::vector<std::string> result = {};

    if (_doc.isOpen())
    {
        if (_doc.workbook().sheetExists(_wsName))
        {
            auto ws = _doc.workbook().worksheet(_wsName);

            for (uint32_t c = _headerFirstCol; c <= _headerLastCol; ++c)
            {
                auto cell = ws.cell(_headerRow, c);
                result.push_back(cell.value());
            }
        }
    }
    return result;
}

std::map<std::string, std::string> ExcelReader::getData()
{
    static std::map<std::string, std::string> data;
    return data;
}

bool ExcelReader::next()
{
    return false;
}

bool ExcelReader::back()
{
    return false;
}
