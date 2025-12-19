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
    engine.loadFromModule("se64", "Main");

    Storage* storage = Storage::instance();

    int result = app.exec();

    storage->deleteInstance();

    return result;
}
