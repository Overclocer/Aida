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

    // Q_PROPERTY(QString currentFolder READ getCurrentFolder WRITE setCurrentFolder);

  public:
    explicit SaveFormatMainPresenter(Generator& generator, QObject* parent = nullptr);

  private:
    Generator& _generator;
};
} // namespace Aida

#endif // SAVEFORMATMAINPRESENTER_H
