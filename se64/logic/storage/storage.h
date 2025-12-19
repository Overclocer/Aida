#ifndef STORAGE_H
#define STORAGE_H

#include "excelreader.h"

class Storage
{
  public:
    static Storage* instance();
    static void deleteInstance();

    Aida::Reader::Excel::ExcelReader& getExcelReader();

  private:
    explicit Storage();

    static Storage* instance_ptr;

    Aida::Reader::Excel::ExcelReader _excelReader;
};

#endif // STORAGE_H
