#include <QGuiApplication>
#include <QQmlApplicationEngine>

#include "excelreader.h"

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

    Aida::Reader::Excel::ExcelReader read = Aida::Reader::Excel::ExcelReader();
    read.setFileName("test.xlsx");
    read.open();
    read.setWorkSheetName("Sheet4");
    read.setHeadersRange("B7:F7");
    qDebug() << read.getHeaderNames();

    return app.exec();
}
