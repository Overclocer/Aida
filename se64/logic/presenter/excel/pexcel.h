#ifndef PEXCEL_H
#define PEXCEL_H

#include <QObject>
#include <qqmlintegration.h>

#include "excelreader.h"

class PExcel : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_UNCREATABLE("Use Factory.")

    Q_PROPERTY(bool fileOpened READ getFileOpened NOTIFY fileOpenedChanged FINAL)
    Q_PROPERTY(QString fileName READ getFileName NOTIFY fileNameChanged FINAL)

  public:
    explicit PExcel(Aida::Reader::Excel::ExcelReader& reader, QObject* parent = nullptr);

    Q_INVOKABLE bool getFileOpened();
    Q_INVOKABLE QString getFileName();

    Q_INVOKABLE void openFile(const QString& url);
    Q_INVOKABLE void closeFile();

  private:
    Aida::Reader::Excel::ExcelReader& _excelReader;

  signals:
    void fileOpenedChanged();
    void fileNameChanged();
};

#endif // PEXCEL_H
