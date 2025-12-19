#include "pexcel.h"

#include <QDebug>
#include <QUrl>

PExcel::PExcel(Aida::Reader::Excel::ExcelReader& reader, QObject* parent) : _excelReader(reader), QObject{parent}
{
}

bool PExcel::getFileOpened()
{
    return _excelReader.isOpen();
}

QString PExcel::getFileName()
{
    return QString::fromStdString(_excelReader.getFileName());
}

void PExcel::openFile(const QString& url)
{
    const QUrl urlstr(url);

    _excelReader.setFilePath(urlstr.toLocalFile().toStdString());
    _excelReader.open();

    emit fileOpenedChanged();
    emit fileNameChanged();
}

void PExcel::closeFile()
{
    _excelReader.close();

    emit fileOpenedChanged();
}
