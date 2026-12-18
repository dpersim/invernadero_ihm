#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include "invernaderocontroller.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    InvernaderoController controller;

    QQmlApplicationEngine engine;
    engine.rootContext()->setContextProperty("ctrl", &controller);

    const QUrl url(QStringLiteral("qrc:/Main.qml"));
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
                     &app, [url](QObject *obj, const QUrl &objUrl) {
        if (!obj && url == objUrl)
            QCoreApplication::exit(-1);
    }, Qt::QueuedConnection);

    engine.load(url);
    return app.exec();
}
