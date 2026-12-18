import QtQuick
import QtQuick.Layouts
import "estilo"

Rectangle {
    height: 100
    color: Estilo.barra

    RowLayout {
        anchors.fill: parent
        spacing: 0
        Repeater {
            model: ["Datos", "Históricos", "Acciones", "Alarmas", "Cerrar sesión"]
            Boton {
                // Configuración (6) y esquema (7) cuelgan de "Acciones"
                readonly property bool activa: index === (Navegacion.seccion >= 6 ? 2 : Navegacion.seccion)
                text: modelData
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.margins: 6
                fondo: activa ? Estilo.oscuro : "transparent"
                texto: activa ? "white" : Estilo.texto
                onClicked: {
                    if (index === 4) Navegacion.cerrar()
                    else Navegacion.ir(index, index === 2 ? Math.max(Navegacion.inv, 1) : undefined)
                }
            }
        }
    }
}
