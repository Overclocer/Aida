#ifndef HOMEMAINPRESENTER_H
#define HOMEMAINPRESENTER_H

#include <QObject>
#include <QQmlEngine>

#include "imageprovider.h"
#include "pluginserver.h"

namespace Aida
{
class HomeMainPresenter : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_UNCREATABLE("Use PresentersFactory.")

  public:
    explicit HomeMainPresenter(PluginServer& pluginServer, ImageProvider* imgProvider, QObject* parent = nullptr);

    Q_INVOKABLE void openServer();
    Q_INVOKABLE void restartServer();
    Q_INVOKABLE void save();
    Q_INVOKABLE void back();
    Q_INVOKABLE void regenerate();
    Q_INVOKABLE void next();
    Q_INVOKABLE void autoGenerate();
    Q_INVOKABLE void setTextColor(const QString& nodeName, const QString& hexColor);

  private:
    PluginServer& _pluginServer;
    ImageProvider* _imgProvider;
};
} // namespace Aida

#endif // HOMEMAINPRESENTER_H
