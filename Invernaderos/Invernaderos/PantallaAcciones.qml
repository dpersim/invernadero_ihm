import QtQuick
import QtQuick.Layouts
import "estilo"

Item {
    GridLayout {
        anchors.fill: parent
        anchors.margins: 24
        columns: 3
        columnSpacing: 24
        rowSpacing: 24

        Tarjeta {
            titulo: "Cambiar modo"
            RowLayout {
                Layout.fillWidth: true
                spacing: 12
                Boton { text: "Todo a automático"; Layout.fillWidth: true }
                Boton { text: "Config."; fondo: Estilo.oscuro; texto: "white"; onClicked: Navegacion.ir(6) }
            }
            Boton { text: "Todo a manual"; Layout.fillWidth: true; Layout.fillHeight: true }
        }
        ControlActuador {
            titulo: "Ventanas cenitales"; estado: "Cerradas"; accion: "Abrir"; manual: true
            onAccionar: Navegacion.ir(5)          // pantalla de confirmación
        }
        ControlActuador { titulo: "Malla de sombreo"; estado: "Recogida"; accion: "Extender" }
        ControlActuador { titulo: "Calefacción"; estado: "Apagada"; accion: "Encender" }
        ControlActuador { titulo: "Riego sectores 1–4"; estado: "Parado"; accion: "Regar" }
        Tarjeta {
            titulo: "Estado bombas y válvulas"
            Text { text: "Esquema del invernadero"; font.pixelSize: 24; color: "#555555" }
            Boton {
                text: "Bombas"
                Layout.fillWidth: true
                Layout.fillHeight: true
                fondo: Estilo.azul
                texto: "white"
                onClicked: Navegacion.ir(7, 3)
            }
        }
    }
}
