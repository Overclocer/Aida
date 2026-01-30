#include "saveformatmainpresenter.h"

#include <QDir>

using namespace Aida;

SaveFormatMainPresenter::SaveFormatMainPresenter(Generator& generator, QObject* parent) : _generator(generator), QObject{parent}
{
    connect(&_generator, &Generator::columnsChanged, this, &SaveFormatMainPresenter::columnsChanged);
}

QString SaveFormatMainPresenter::getCurrentFolderName()
{
    return QDir(_generator.getPathToSave()).dirName();
}

void SaveFormatMainPresenter::setCurrentFolderPath(const QString& path)
{
    const QUrl url(path);
    const QString folder = url.toLocalFile();

    _generator.setPathToSave(folder);
    emit currentFolderNameChanged();
}

void SaveFormatMainPresenter::setTypeFormat(const QString& type)
{
    _generator.setTypeToSave(type);
}

void SaveFormatMainPresenter::setTypeFormatFileName(const int index)
{
    switch (index)
    {
    case 0:
        _generator.setTypeFileNameToSave(Generator::TypeFileNameToSave::DataTime);
        break;
    case 1:
        _generator.setTypeFileNameToSave(Generator::TypeFileNameToSave::ColumnData);
        break;
    default:
        _generator.setTypeFileNameToSave(Generator::TypeFileNameToSave::DataTime);
    }
}

void SaveFormatMainPresenter::columnsChanged()
{
    _columnsData = _generator.getColumns();
    emit columnsDataChanged();
}
