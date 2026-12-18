import QtQuick
import QtQuick.Controls

// Botón grande (apto para guantes). Se cambia con fondo / texto.
Button {
    id: b
    property color fondo: Estilo.boton
    property color texto: Estilo.texto

    implicitHeight: 64
    font { pixelSize: 26; bold: true }

    contentItem: Text {
        text: b.text
        font: b.font
        color: b.texto
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }
    background: Rectangle {
        radius: 8
        color: b.fondo
        opacity: b.down ? 0.7 : 1
    }
}
