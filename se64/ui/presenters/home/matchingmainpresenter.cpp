#include "matchingmainpresenter.h"

using namespace Aida;

MatchingMainPresenter::MatchingMainPresenter(Generator& generator, QObject* parent) : _generator(generator), QObject{parent}
{
    connect(&_generator, &Generator::columnsChanged, this, &MatchingMainPresenter::columnsChanged);
    connect(&_generator, &Generator::nodesChanged, this, &MatchingMainPresenter::nodesChanged);

    _matchingListModel = new MatchingListModel(_generator.getMatchingRef(), this);

    _matchingListModel->setLayers({"l1", "l2"});
    _matchingListModel->setColumns({"c1", "c2"});
    _matchingListModel->setAdditionsText({});
    _matchingListModel->setAdditionsImage({"FIT", "CROP", "FILL", "TILL"});
}

MatchingListModel* MatchingMainPresenter::getMatchingListModel()
{
    return _matchingListModel;
}

void MatchingMainPresenter::addEmpty()
{
    _matchingListModel->addEmpty();
    _generator.addMessage("Добавлено пустое соотнесение");
}

void MatchingMainPresenter::removeSelected(const int index)
{
    if (_matchingListModel->removeSelected(index))
    {
        _generator.addMessage("Соотнесение: " + QString::number(index + 1) + " удалено");
    }
    else
    {
        _generator.addMessage("Не удалось удалить соотнесение: " + QString::number(index + 1));
    }
}

void MatchingMainPresenter::columnsChanged()
{
    auto c = _generator.getColumns();
    _matchingListModel->setColumns(c);
}

void MatchingMainPresenter::nodesChanged()
{
    auto n = _generator.getNodes();
    _matchingListModel->setLayers(n);
}
