#ifndef MATCHINGMAINPRESENTER_H
#define MATCHINGMAINPRESENTER_H

#include "generator.h"
#include "matchinglistmodel.h"
#include <QObject>
#include <QQmlEngine>

namespace Aida
{
class MatchingMainPresenter : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_UNCREATABLE("Use PresentersFactory.")

    Q_PROPERTY(MatchingListModel* matchingListModel READ getMatchingListModel CONSTANT)
  public:
    explicit MatchingMainPresenter(Generator& generator, QObject* parent = nullptr);

    Q_INVOKABLE MatchingListModel* getMatchingListModel();
    Q_INVOKABLE void addEmpty();
    Q_INVOKABLE void removeSelected(const int index);

  private slots:
    void columnsChanged();
    void nodesChanged();

  private:
    Generator& _generator;
    MatchingListModel* _matchingListModel;
};
} // namespace Aida

#endif // MATCHINGMAINPRESENTER_H
