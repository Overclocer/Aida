#ifndef PEXCELMATHCING_H
#define PEXCELMATHCING_H

#include <QObject>
#include <qqmlintegration.h>

#include "excelreader.h"

class PExcelMathcing : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_UNCREATABLE("Use Factory.")

    Q_PROPERTY(bool fileOpened READ getFileOpened NOTIFY fileOpenedChanged FINAL)

  public:
    explicit PExcelMathcing(Aida::Reader::Excel::ExcelReader& reader, QObject* parent = nullptr);

    Q_INVOKABLE bool getFileOpened();

  private:
    Aida::Reader::Excel::ExcelReader& _excelReader;

  signals:
    void fileOpenedChanged();
};

#endif // PEXCELMATHCING_H
