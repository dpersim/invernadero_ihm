import QtQuick
import QtQuick.Layouts
import "estilo"

// Panel de confirmación reutilizable (pantalla completa o dentro de un Popup)
Tarjeta {
    id: p
    property string pregunta
    property var consecuencias: []
    property string textoSi
    signal aceptar()
    signal cancelar()

    Text {
        text: p.pregunta
        Layout.alignment: Qt.AlignHCenter
        font { pixelSize: 40; bold: true }
        color: Estilo.texto
    }
    Text {
        text: "Consecuencias:"
        Layout.topMargin: 30
        Layout.leftMargin: 40
        font.pixelSize: 30
        color: Estilo.texto
    }
    Repeater {
        model: p.consecuencias
        Text {
            text: "• " + modelData
            Layout.fillWidth: true
            Layout.leftMargin: 40
            wrapMode: Text.WordWrap
            font.pixelSize: 30
            color: Estilo.texto
        }
    }
    Item { Layout.fillHeight: true }
    RowLayout {
        Layout.fillWidth: true
        spacing: 24
        Boton {
            text: "Cancelar"; fondo: Estilo.rojo; texto: "white"
            Layout.fillWidth: true; Layout.preferredWidth: 1; implicitHeight: 100
            onClicked: p.cancelar()
        }
        Boton {
            text: p.textoSi; fondo: Estilo.oscuro; texto: "white"
            Layout.fillWidth: true; Layout.preferredWidth: 1; implicitHeight: 100
            onClicked: p.aceptar()
        }
    }
}
