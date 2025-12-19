#include "pexcelmathcing.h"

PExcelMathcing::PExcelMathcing(Aida::Reader::Excel::ExcelReader& reader, QObject* parent)
    : _excelReader(reader), QObject{parent}
{
}

bool PExcelMathcing::getFileOpened()
{
    return _excelReader.isOpen();
}
