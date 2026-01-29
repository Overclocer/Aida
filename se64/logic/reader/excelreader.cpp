#include "excelreader.h"

#include <QDebug>

using namespace Aida;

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

std::string ExcelReader::getFileName() const
{
    return _fileName;
}

bool ExcelReader::open(const std::string& filePath)
{
    if (_doc.isOpen())
    {
        close();
    }

    try
    {
        _doc.open(filePath);
    }
    catch (const std::exception& e)
    {
        qDebug() << "open failed:" << e.what();
    }
    catch (...)
    {
        qDebug() << "open failed: unknown exception";
    }

    _fileName = _doc.name();
    return _doc.isOpen();
}

void ExcelReader::close()
{
    _fileName = "";
    _wsName = "";
    _columnsNames.clear();
    _currentRow = -1;

    _doc.close();
}

bool ExcelReader::isOpen() const
{
    return _doc.isOpen();
}

std::vector<std::string> ExcelReader::getSources() const
{
    const std::vector<std::string> result = {};

    try
    {
        if (!_doc.isOpen())
        {
            return {};
        }

        return _doc.workbook().worksheetNames();
    }
    catch (const std::exception& e)
    {
        qDebug() << "getSources failed:" << e.what();
    }
    catch (...)
    {
        qDebug() << "getSources failed: unknown exception";
    }

    return {};
}

bool ExcelReader::setSource(const std::string& source)
{
    try
    {
        if (!_doc.isOpen())
        {
            return {};
        }

        if (_doc.workbook().sheetExists(source))
        {
            _wsName = source;
            return true;
        }
    }
    catch (const std::exception& e)
    {
        qDebug() << "setSource failed:" << e.what();
    }
    catch (...)
    {
        qDebug() << "setSource failed: unknown exception";
    }

    return false;
}

std::string ExcelReader::getCondition() const
{
    return _range;
};

bool ExcelReader::setCondition(const std::string& range)
{
    try
    {
        if (!_doc.isOpen())
        {
            return false;
        }

        if (_doc.workbook().sheetExists(_wsName))
        {
            auto ws = _doc.workbook().worksheet(_wsName);
            const OpenXLSX::XLCellRange headerRange = ws.range(range);
            _range = range;

            _headerRow = headerRange.topLeft().row();
            _headerFirstCol = headerRange.topLeft().column();
            _headerLastCol = headerRange.bottomRight().column();

            _currentRow = _headerRow;
            return true;
        }
    }
    catch (const std::exception& e)
    {
        qDebug() << "setCondition failed:" << e.what();
    }
    catch (...)
    {
        qDebug() << "setCondition failed: unknown exception";
    }
    _range = "";
    return false;
}

std::vector<std::string> ExcelReader::getColumnNames()
{
    std::vector<std::string> result = {};

    try
    {
        if (!_doc.isOpen())
        {
            return {};
        }

        auto ws = _doc.workbook().worksheet(_wsName);
        for (uint32_t c = _headerFirstCol; c <= _headerLastCol; ++c)
        {
            OpenXLSX::XLCellValue cell = ws.cell(_headerRow, c).value();
            auto valueType = cell.type();

            switch (valueType)
            {
            case OpenXLSX::XLValueType::String:
                result.push_back(cell.get<std::string>());
                break;
            case OpenXLSX::XLValueType::Empty:
                result.push_back("");
                break;
            case OpenXLSX::XLValueType::Boolean:
                result.push_back(cell.get<bool>() ? "true" : "false");
                break;
            case OpenXLSX::XLValueType::Integer:
                result.push_back(std::to_string(cell.get<int64_t>()));
                break;
            case OpenXLSX::XLValueType::Float:
                result.push_back(std::to_string(cell.get<double>()));
                break;
            case OpenXLSX::XLValueType::Error:
                break;
            }
        }
        _columnsNames = result;
        return result;
    }
    catch (const std::exception& e)
    {
        qDebug() << "setCondition failed:" << e.what();
    }
    catch (...)
    {
        qDebug() << "setCondition failed: unknown exception";
    }

    return result;
}

std::map<std::string, std::string> ExcelReader::getColumnData()
{
    std::map<std::string, std::string> result = {};

    try
    {
        if (!_doc.isOpen())
        {
            return {};
        }

        auto ws = _doc.workbook().worksheet(_wsName);
        for (uint32_t c = _headerFirstCol; c <= _headerLastCol; ++c)
        {
            OpenXLSX::XLCellValue cell = ws.cell(_currentRow, c).value();
            auto valueType = cell.type();

            switch (valueType)
            {
            case OpenXLSX::XLValueType::String:
                result[_columnsNames[c - _headerFirstCol]] = cell.get<std::string>();
                // result.push_back(cell.get<std::string>());
                break;
            case OpenXLSX::XLValueType::Empty:
                result[_columnsNames[c - _headerFirstCol]] = "";
                // result.push_back("");
                break;
            case OpenXLSX::XLValueType::Boolean:
                result[_columnsNames[c - _headerFirstCol]] = cell.get<bool>() ? "true" : "false";
                // result.push_back(cell.get<bool>() ? "true" : "false");
                break;
            case OpenXLSX::XLValueType::Integer:
                result[_columnsNames[c - _headerFirstCol]] = std::to_string(cell.get<int64_t>());
                // result.push_back(std::to_string(cell.get<int64_t>()));
                break;
            case OpenXLSX::XLValueType::Float:
                result[_columnsNames[c - _headerFirstCol]] = std::to_string(cell.get<double>());
                // result.push_back(std::to_string(cell.get<double>()));
                break;
            case OpenXLSX::XLValueType::Error:
                break;
            }
        }
    }
    catch (const std::exception& e)
    {
        qDebug() << "getColumnData failed:" << e.what();
    }
    catch (...)
    {
        qDebug() << "getColumnData failed: unknown exception";
    }

    return result;
}

bool ExcelReader::next()
{
    _currentRow++;
    auto c = getColumnData();

    size_t s = 0;
    for (const auto& i : c)
    {
        if (i.second.empty())
        {
            ++s;
        }
    }

    if (s == c.size())
    {
        _currentRow--;
        return false;
    }

    return true;
}

bool ExcelReader::back()
{
    if (_currentRow - 1 == _headerRow)
    {
        return false;
    }
    _currentRow--;
    return true;
}
