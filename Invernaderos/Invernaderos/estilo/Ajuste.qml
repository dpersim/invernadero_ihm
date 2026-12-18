import QtQuick
import QtQuick.Layouts

// Valor numérico con botones + / − que respetan el rango [min, max]
RowLayout {
    id: a
    property string texto
    property string unidad
    property int valor
    property int min: 0
    property int max: 100
    property int paso: 1

    Layout.fillWidth: true
    spacing: 12

    Text {
        text: a.texto
        Layout.fillWidth: true
        wrapMode: Text.WordWrap
        font.pixelSize: 26
        color: Estilo.texto
    }
    Rectangle {
        implicitWidth: 120
        implicitHeight: 72
        radius: 8
        color: "white"
        border { width: 3; color: Estilo.texto }
        Text { anchors.centerIn: parent; text: a.valor; font { pixelSize: 34; bold: true } }
    }
    Text { text: a.unidad; font.pixelSize: 26; color: Estilo.texto }
    ColumnLayout {
        Boton { text: "+"; Layout.preferredWidth: 90; onClicked: a.valor = Math.min(a.max, a.valor + a.paso) }
        Boton { text: "−"; Layout.preferredWidth: 90; onClicked: a.valor = Math.max(a.min, a.valor - a.paso) }
    }
}
