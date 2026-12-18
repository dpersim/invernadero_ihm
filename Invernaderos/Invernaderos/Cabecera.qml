import QtQuick
import QtQuick.Controls
import "estilo"

// Usuario + título (desplegable si hay "modelo") + estado + aviso de alarma crítica
Item {
    id: c
    property string titulo: ""
    property var modelo: []
    property int base: 0              // índice del invernadero que corresponde a la 1ª opción
    property bool alarma: true
    property string estado: "Modo automático"

    height: 130

    Rectangle {
        id: pill
        x: 24; y: 28
        width: pillTxt.width + 36; height: 44; radius: 22
        color: "transparent"
        border { width: 2; color: Estilo.texto }
        Text {
            id: pillTxt
            anchors.centerIn: parent
            text: "Usuario: " + Navegacion.rol
            font { pixelSize: 20; bold: true }
        }
    }

    // Desplegable de invernadero
    ComboBox {
        id: sel
        visible: c.modelo.length > 0
        x: pill.x + pill.width + 12; y: 10
        width: 440; height: 80
        model: c.modelo
        font { pixelSize: 44; bold: true }
        onActivated: (i) => Navegacion.inv = i + c.base
        background: null
        contentItem: Text {
            text: sel.displayText; font: sel.font; color: Estilo.texto
            verticalAlignment: Text.AlignVCenter
        }
        indicator: Text {
            x: sel.width - width; anchors.verticalCenter: parent.verticalCenter
            text: "▼"; font.pixelSize: 34
        }
        delegate: ItemDelegate { width: sel.width; height: 72; text: modelData; font.pixelSize: 30 }
    }
    Binding { target: sel; property: "currentIndex"; value: Navegacion.inv - c.base }

    Text {
        visible: c.modelo.length === 0
        x: pill.x + pill.width + 12; y: 20
        text: c.titulo
        font { pixelSize: 44; bold: true }
        color: Estilo.texto
    }

    Text {
        x: 24; y: 90
        text: c.estado + " · 07:42"
        font.pixelSize: 22
        color: "#555555"
    }

    // Aviso de alarma crítica: acceso en 1 clic
    Rectangle {
        visible: c.alarma
        anchors { right: parent.right; rightMargin: 24 }
        y: 18; width: 920; height: 90; radius: 10
        color: Estilo.rojo
        Text {
            anchors.centerIn: parent
            text: "⚠ Crítica · Inv. 2: temperatura 38,4 °C · Ver"
            font { pixelSize: 30; bold: true }
            color: "white"
        }
        TapHandler { onTapped: Navegacion.ir(4, 2) }
    }
}
