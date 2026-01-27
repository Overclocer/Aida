#ifndef SOURCEDATAMAINPRESENTER_H
#define SOURCEDATAMAINPRESENTER_H

#include <QObject>
#include <QQmlEngine>

#include "generator.h"

namespace Aida
{
class SourceDataMainPresenter : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_UNCREATABLE("Use PresentersFactory.")

    Q_PROPERTY(QString fileName READ getFileName NOTIFY fileNameChanged);
    Q_PROPERTY(QStringList sources READ getSources NOTIFY sourcesChanged);
    Q_PROPERTY(QString condition READ getCondition WRITE setCondition NOTIFY conditionChanged)
  public:
    explicit SourceDataMainPresenter(Generator& generator, QObject* parent = nullptr);

    Q_INVOKABLE void openFile(const QString& path);
    Q_INVOKABLE QString getFileName();

    Q_INVOKABLE QStringList getSources();
    Q_INVOKABLE void setSource(const QString& source);

    Q_INVOKABLE QString getCondition();
    Q_INVOKABLE void setCondition(const QString& condition);

  private:
    Generator& _generator;

  signals:
    void fileNameChanged();
    void sourcesChanged();
    void conditionChanged();
};
} // namespace Aida

#endif // SOURCEDATAMAINPRESENTER_H
