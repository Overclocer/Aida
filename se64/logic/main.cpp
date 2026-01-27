#include <QGuiApplication>
#include <QQmlApplicationEngine>

#include "storage.h"

int main(int argc, char* argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);

    Aida::Storage* storage = Aida::Storage::instance();
    engine.addImageProvider(QLatin1String("aida"), storage->getImageProvider());

    engine.loadFromModule("se64", "Main");

    int result = app.exec();

    storage->deleteInstance();

    return result;
}
