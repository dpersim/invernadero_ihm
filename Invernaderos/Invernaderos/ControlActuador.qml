import QtQuick
import QtQuick.Layouts
import "estilo"

// Tarjeta de un actuador: estado, Auto/Manual y botón de acción (solo en manual)
Tarjeta {
    id: c
    property string estado
    property string accion
    property bool manual: false
    signal accionar()

    RowLayout {
        Layout.fillWidth: true
        Text { text: "Estado"; Layout.fillWidth: true; font.pixelSize: 24; color: "#555555" }
        Text { text: c.estado; font { pixelSize: 24; bold: true } }
    }
    RowLayout {
        Layout.fillWidth: true
        spacing: 12
        Boton {
            text: "Auto"
            Layout.fillWidth: true; Layout.preferredWidth: 1
            fondo: c.manual ? Estilo.boton : Estilo.verde
            texto: c.manual ? Estilo.texto : "white"
            onClicked: c.manual = false
        }
        Boton {
            text: "Manual"
            Layout.fillWidth: true; Layout.preferredWidth: 1
            fondo: c.manual ? Estilo.verde : Estilo.boton
            texto: c.manual ? "white" : Estilo.texto
            onClicked: c.manual = true
        }
    }
    Boton {
        text: c.accion
        enabled: c.manual
        Layout.fillWidth: true
        Layout.fillHeight: true
        fondo: enabled ? Estilo.azul : Estilo.boton
        texto: enabled ? "white" : Estilo.texto
        onClicked: c.accionar()
    }
}
