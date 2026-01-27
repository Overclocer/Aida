#include "sourcedatamainpresenter.h"

using namespace Aida;

SourceDataMainPresenter::SourceDataMainPresenter(Generator& generator, QObject* parent) : _generator(generator), QObject{parent}
{
    connect(&_generator, &Generator::fileChanged, this, &SourceDataMainPresenter::fileNameChanged);
    connect(&_generator, &Generator::fileChanged, this, &SourceDataMainPresenter::sourcesChanged);
    connect(&_generator, &Generator::fileChanged, this, &SourceDataMainPresenter::conditionChanged);
    connect(&_generator, &Generator::conditionChanged, this, &SourceDataMainPresenter::conditionChanged);
}

void SourceDataMainPresenter::openFile(const QString& path)
{
    _generator.openFile(path);
}

QString SourceDataMainPresenter::getFileName()
{
    return _generator.getFileName();
}

QStringList SourceDataMainPresenter::getSources()
{
    return _generator.getSources();
}

void SourceDataMainPresenter::setSource(const QString& source)
{
    _generator.setSource(source);
}

QString SourceDataMainPresenter::getCondition()
{
    return _generator.getCondition();
}

void SourceDataMainPresenter::setCondition(const QString& condition)
{
    _generator.setCondition(condition);
}
