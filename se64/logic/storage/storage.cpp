#include "storage.h"

#include <QDebug>

Storage* Storage::instance_ptr = nullptr;

Storage* Storage::instance()
{
    if (instance_ptr == nullptr)
    {
        instance_ptr = new Storage();
    }
    return instance_ptr;
};

Storage::Storage()
{
}

void Storage::deleteInstance()
{
    delete instance_ptr;
    instance_ptr = nullptr;
}

Aida::Reader::Excel::ExcelReader& Storage::getExcelReader()
{
    return _excelReader;
}
