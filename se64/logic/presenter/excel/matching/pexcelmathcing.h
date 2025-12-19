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
    Q_PROPERTY(QStringList wsNames READ getWsNames NOTIFY wsNamesChanged FINAL)
    Q_PROPERTY(QStringList columnsNames READ getColumnsNames NOTIFY columnsNamesChanged FINAL)

  public:
    explicit PExcelMathcing(Aida::Reader::Excel::ExcelReader& reader, QObject* parent = nullptr);

    Q_INVOKABLE bool getFileOpened() const;
    Q_INVOKABLE QStringList getWsNames() const;

    Q_INVOKABLE void setActiveWsName(const QString& wsName);
    Q_INVOKABLE void setRange(const QString& range);

    Q_INVOKABLE QStringList getColumnsNames();

  private:
    Aida::Reader::Excel::ExcelReader& _excelReader;

  signals:
    void fileOpenedChanged();
    void wsNamesChanged();
    void columnsNamesChanged();
};

#endif // PEXCELMATHCING_H
