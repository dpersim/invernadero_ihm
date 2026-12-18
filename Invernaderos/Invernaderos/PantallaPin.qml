import QtQuick
import QtQuick.Layouts
import "estilo"

Item {
    id: p
    property string pin: ""
    property bool error: false
    // El PIN decide el rol
    readonly property var roles: ({ "1234": "Agricultor", "2222": "Administrador", "9999": "Mantenimiento" })

    function tecla(t) {
        error = false
        if (t === "Borrar") pin = pin.slice(0, -1)
        else if (t !== "Entrar") { if (pin.length < 4) pin += t }
        else if (roles[pin]) { Navegacion.rol = roles[pin]; pin = "" }
        else { error = true; pin = "" }
    }

    Column {
        x: 24; y: 24
        Text { text: "Invernaderos"; font { pixelSize: 44; bold: true }; color: Estilo.texto }
        Text { text: "Sesión cerrada · 07:42"; font.pixelSize: 22; color: "#555555" }
    }

    Tarjeta {
        anchors.centerIn: parent
        anchors.verticalCenterOffset: 60
        width: 660
        height: 780

        Text {
            text: "Introduzca su PIN"
            Layout.alignment: Qt.AlignHCenter
            font { pixelSize: 36; bold: true }
        }
        Row {
            Layout.alignment: Qt.AlignHCenter
            Layout.topMargin: 20
            spacing: 20
            Repeater {
                model: 4
                Rectangle {
                    width: 24; height: 24; radius: 12
                    border { width: 3; color: Estilo.texto }
                    color: index < p.pin.length ? Estilo.texto : "transparent"
                }
            }
        }
        Text {
            text: p.error ? "PIN incorrecto" : "Agricultor · Administrador · Mantenimiento"
            Layout.alignment: Qt.AlignHCenter
            Layout.topMargin: 10
            font.pixelSize: 24
            color: p.error ? Estilo.rojo : "#555555"
        }
        GridLayout {
            columns: 3
            uniformCellWidths: true
            uniformCellHeights: true
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.topMargin: 10
            Repeater {
                model: ["1", "2", "3", "4", "5", "6", "7", "8", "9", "Borrar", "0", "Entrar"]
                Boton {
                    text: modelData
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    font.pixelSize: 36
                    fondo: modelData === "Entrar" ? Estilo.oscuro : Estilo.boton
                    texto: modelData === "Entrar" ? "white" : Estilo.texto
                    onClicked: p.tecla(modelData)
                }
            }
        }
    }
}
