#ifndef MATCHINGLISTMODEL_H
#define MATCHINGLISTMODEL_H

#include <QAbstractListModel>
#include <QObject>
#include <QQmlEngine>
#include <QVector>

#include "matching.h"

namespace Aida
{
class MatchingListModel : public QAbstractListModel
{
    Q_OBJECT
    QML_ELEMENT
    QML_UNCREATABLE("Why?")

    Q_PROPERTY(QStringList types READ getTypes CONSTANT)
    Q_PROPERTY(QStringList layers READ getLayers WRITE setLayers NOTIFY layersChanged)
    Q_PROPERTY(QStringList columns READ getColumns WRITE setColumns NOTIFY columnsChanged)
    Q_PROPERTY(QStringList additionsImage READ getAdditionsImage WRITE setAdditionsImage NOTIFY additionsImageChanged)
    Q_PROPERTY(QStringList additionsText READ getAdditionsText WRITE setAdditionsText NOTIFY additionsTextChanged)
  public:
    explicit MatchingListModel(QVector<Matching>& items, QObject* parent = nullptr);

    enum Roles
    {
        LayerRole = Qt::UserRole + 1, // Слой фигмы
        ColumnRole,                   // Колонка данных
        AdditionRole,                 // Дополнение
        TypeRole,                     // Тип соотнесения
    };
    Q_ENUM(Roles);

    Q_INVOKABLE QStringList getTypes() const;
    Q_INVOKABLE QStringList getLayers() const;
    Q_INVOKABLE void setLayers(const QStringList& list);
    Q_INVOKABLE QStringList getColumns() const;
    Q_INVOKABLE void setColumns(const QStringList& list);
    Q_INVOKABLE QStringList getAdditionsImage() const;
    Q_INVOKABLE void setAdditionsImage(const QStringList& list);
    Q_INVOKABLE QStringList getAdditionsText() const;
    Q_INVOKABLE void setAdditionsText(const QStringList& list);

    Q_INVOKABLE void addEmpty();
    Q_INVOKABLE bool removeSelected(const int index);

    int rowCount(const QModelIndex& parent = QModelIndex()) const override;
    QVariant data(const QModelIndex& index, int role = Qt::DisplayRole) const override;
    bool setData(const QModelIndex& index, const QVariant& value, int role) override;
    Qt::ItemFlags flags(const QModelIndex& index) const override;
    QHash<int, QByteArray> roleNames() const override;

  private:
    QVector<Matching>& _items;

    QStringList _layers;
    QStringList _columns;
    QStringList _additionsImage;
    QStringList _additionsText;

  signals:
    void layersChanged();
    void columnsChanged();
    void additionsImageChanged();
    void additionsTextChanged();
};
} // namespace Aida

#endif // MATCHINGLISTMODEL_H
