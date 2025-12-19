#include "pexcelmathcing.h"

#include <QDebug>

PExcelMathcing::PExcelMathcing(Aida::Reader::Excel::ExcelReader& reader, QObject* parent)
    : _excelReader(reader), QObject{parent}
{
}

bool PExcelMathcing::getFileOpened() const
{
    return _excelReader.isOpen();
}

Q_INVOKABLE QStringList PExcelMathcing::getWsNames() const
{
    QStringList result;
    auto wsNames = _excelReader.getWorkSheetsNames();

    for (const std::string& s : wsNames)
    {
        result.append(QString::fromStdString(s));
    }

    return result;
}

void PExcelMathcing::setActiveWsName(const QString& wsName)
{
    _excelReader.setWorkSheetName(wsName.toStdString());
}

void PExcelMathcing::setRange(const QString& range)
{
    _excelReader.setHeadersRange(range.toStdString());
}

QStringList PExcelMathcing::getColumnsNames()
{
    QStringList result;
    auto columnsNames = _excelReader.getHeaderNames();

    for (const std::string& s : columnsNames)
    {
        result.append(QString::fromStdString(s));
    }

    return result;
}
