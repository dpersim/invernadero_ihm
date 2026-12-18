cmake_minimum_required(VERSION 3.21)
project(Invernaderos VERSION 1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# QtGraphs (2D) necesita Qt 6.8 o superior
find_package(Qt6 6.8 REQUIRED COMPONENTS Quick QuickControls2 Widgets Charts Graphs)
qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(appInvernaderos main.cpp)

# Los singletons del import "estilo" (colores y navegación)
set_source_files_properties(estilo/Estilo.qml estilo/Navegacion.qml
    PROPERTIES QT_QML_SINGLETON_TYPE TRUE)

qt_add_qml_module(appInvernaderos
    URI Invernaderos
    VERSION 1.0
    NO_CACHEGEN
    QML_FILES
        Main.qml
        PantallaPin.qml
        Aplicacion.qml
        Cabecera.qml
        BarraNav.qml
        PantallaDatos.qml
        PantallaHistoricos.qml
        GraficaCharts.qml
        GraficaGraphs.qml
        PantallaAcciones.qml
        ControlActuador.qml
        PantallaConfig.qml
        PantallaEsquema.qml
        PantallaAlarmas.qml
        PantallaAlarmaActiva.qml
        PantallaConfirmar.qml
        PanelConfirmar.qml
        estilo/Estilo.qml
        estilo/Navegacion.qml
        estilo/Tarjeta.qml
        estilo/Fila.qml
        estilo/Boton.qml
        estilo/Ajuste.qml
    RESOURCES
        estilo/qmldir
)

target_link_libraries(appInvernaderos PRIVATE
    Qt6::Quick Qt6::QuickControls2 Qt6::Widgets Qt6::Charts Qt6::Graphs)
