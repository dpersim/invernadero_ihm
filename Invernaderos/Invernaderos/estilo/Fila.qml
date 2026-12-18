import QtQuick
import QtQuick.Layouts

// Fila "nombre ........ valor". nivel: 0 normal · 1 naranja · 2 rojo · 3 amarillo
Rectangle {
    property string nombre
    property string valor
    property int nivel: 0

    Layout.fillWidth: true
    implicitHeight: 56
    radius: 8
    color: ["transparent", Estilo.naranja, Estilo.rojo, Estilo.amarillo][nivel]

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 12
        anchors.rightMargin: 12
        Text {
            text: nombre
            Layout.fillWidth: true
            font.pixelSize: 26
            color: nivel === 2 ? "white" : Estilo.texto
        }
        Text {
            text: valor
            font { pixelSize: 26; bold: true }
            color: nivel === 2 ? "white" : Estilo.texto
        }
    }
}
