import QtQuick
import QtQuick.Controls
import "estilo"

ApplicationWindow {
    width: 1920
    height: 1080
    visible: true
    title: "Invernaderos"
    color: Estilo.fondo

    PantallaPin { anchors.fill: parent; visible: Navegacion.rol === "" }

    // La aplicación se crea al entrar y se destruye al cerrar sesión
    Loader {
        anchors.fill: parent
        active: Navegacion.rol !== ""
        sourceComponent: Aplicacion { }
    }
}
