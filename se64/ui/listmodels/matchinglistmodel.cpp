#include "matchinglistmodel.h"

using namespace Aida;

MatchingListModel::MatchingListModel(QVector<Matching>& items, QObject* parent) : _items(items), QAbstractListModel{parent}
{
}

Q_INVOKABLE QStringList MatchingListModel::getTypes() const
{
    static QStringList types = {"Текст", "Изображение"};
    return types;
}

QStringList MatchingListModel::getLayers() const
{
    return _layers;
}

void MatchingListModel::setLayers(const QStringList& list)
{
    _layers = list;
    emit layersChanged();
}

QStringList MatchingListModel::getColumns() const
{
    return _columns;
}

void MatchingListModel::setColumns(const QStringList& list)
{
    _columns = list;
    emit columnsChanged();
}

QStringList MatchingListModel::getAdditionsImage() const
{
    return _additionsImage;
}

void MatchingListModel::setAdditionsImage(const QStringList& list)
{
    _additionsImage = list;
    emit additionsImageChanged();
}

QStringList MatchingListModel::getAdditionsText() const
{
    return _additionsText;
}

void MatchingListModel::setAdditionsText(const QStringList& list)
{
    _additionsText = list;
    emit additionsTextChanged();
}

void MatchingListModel::addEmpty()
{
    beginInsertRows({}, _items.size(), _items.size());
    _items.push_back(Matching{});
    endInsertRows();
}

bool MatchingListModel::removeSelected(const int index)
{
    if (index < 0 || index >= (int)_items.size())
    {
        return false;
    }

    beginRemoveRows({}, index, index);
    _items.erase(_items.begin() + index);
    endRemoveRows();
    return true;
}

int MatchingListModel::rowCount(const QModelIndex& parent) const
{
    Q_UNUSED(parent)
    return _items.size();
}

QVariant MatchingListModel::data(const QModelIndex& index, int role) const
{
    if (!index.isValid() || index.row() < 0 || index.row() >= _items.size())
    {
        return {};
    }

    const Matching& m = _items.at(index.row());

    switch (role)
    {
    case LayerRole:
        return m._layer;
    case ColumnRole:
        return m._column;
    case AdditionRole:
        return m._addition;
    case TypeRole:
        return static_cast<int>(m._type);
    default:
        return {};
    }

    return {};
}

bool MatchingListModel::setData(const QModelIndex& index, const QVariant& value, int role)
{
    if (!index.isValid() || index.row() < 0 || index.row() >= _items.size())
    {
        return false;
    }

    Matching& m = _items[index.row()];

    switch (role)
    {
    case TypeRole: {
        m._type = static_cast<Matching::Type>(value.toInt());
        m._addition = "";
        emit dataChanged(index, index, {AdditionRole});
        break;
    };
    case LayerRole:
        m._layer = value.toString();
        break;
    case ColumnRole:
        m._column = value.toString();
        break;
    case AdditionRole:
        m._addition = value.toString();
        break;
    default:
        return false;
    }

    emit dataChanged(index, index, {role});
    return true;
}

Qt::ItemFlags MatchingListModel::flags(const QModelIndex& index) const
{
    if (!index.isValid())
        return Qt::NoItemFlags;

    return Qt::ItemIsEnabled | Qt::ItemIsSelectable | Qt::ItemIsEditable;
}

QHash<int, QByteArray> MatchingListModel::roleNames() const
{
    static QHash<int, QByteArray> roles = {{LayerRole, "layerFigma"}, {ColumnRole, "column"}, {AdditionRole, "addition"}, {TypeRole, "type"}};
    return roles;
}
