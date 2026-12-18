import QtQuick
import QtQuick.Layouts

// Panel con borde. nivel: 0 normal · 1 naranja · 2 rojo
Rectangle {
    id: t
    property string titulo: ""
    property int nivel: 0
    default property alias contenido: col.data

    Layout.fillWidth: true
    Layout.fillHeight: true
    Layout.preferredWidth: 1          // columnas del mismo ancho

    color: Estilo.tarjeta
    radius: 10
    border.width: nivel > 0 ? 5 : 2
    border.color: [Estilo.texto, Estilo.naranja, Estilo.rojo][nivel]

    ColumnLayout {
        id: col
        anchors.fill: parent
        anchors.margins: 24
        spacing: 6
        Text {
            visible: t.titulo !== ""
            text: t.titulo
            font { pixelSize: 28; bold: true }
            color: Estilo.texto
        }
    }
}
