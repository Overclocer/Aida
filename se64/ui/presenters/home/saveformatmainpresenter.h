#ifndef SAVEFORMATMAINPRESENTER_H
#define SAVEFORMATMAINPRESENTER_H

#include <QObject>
#include <QQmlEngine>

#include "generator.h"

namespace Aida
{
class SaveFormatMainPresenter : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_UNCREATABLE("Use PresentersFactory.")

    Q_PROPERTY(QString currentFolderName READ getCurrentFolderName NOTIFY currentFolderNameChanged);
    Q_PROPERTY(QStringList typesSaveFormat MEMBER _typesSaveFormat CONSTANT);
    Q_PROPERTY(QStringList typesFormatFileName MEMBER _typesFormatFileName CONSTANT);
    Q_PROPERTY(QStringList columnsData MEMBER _columnsData NOTIFY columnsDataChanged);

  public:
    explicit SaveFormatMainPresenter(Generator& generator, QObject* parent = nullptr);

    QString getCurrentFolderName();
    Q_INVOKABLE void setCurrentFolderPath(const QString& path);

    Q_INVOKABLE void setTypeFormat(const QString& type);
    Q_INVOKABLE void setTypeFormatFileName(const int index);

  private:
    void columnsChanged();

    Generator& _generator;
    QStringList _typesSaveFormat{".png", ".jpeg"};
    QStringList _typesFormatFileName{"Дата и время", "Колонка данных"};
    QStringList _columnsData;
  signals:
    void currentFolderNameChanged();
    void columnsDataChanged();
};
} // namespace Aida

#endif // SAVEFORMATMAINPRESENTER_H
