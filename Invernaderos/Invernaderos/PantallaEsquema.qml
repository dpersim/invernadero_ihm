import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Shapes
import "estilo"

// Esquema de bombas y válvulas (invernadero 3). Pulsar la válvula V3 muestra su panel.
Item {
    // [estado válvula, estado sector, suelo, color]
    readonly property var valvulas: [
        ["abierta", "Regando", "Suelo 42 %", Estilo.verdeOk],
        ["cerrada", "Parado", "Suelo 38 %", Estilo.gris],
        ["atascada", "Alarma: atascada", "Suelo 91 %", Estilo.naranja],
        ["cerrada", "Parado", "Suelo 36 %", Estilo.gris]
    ]

    // Invernadero (tejado + paredes)
    Shape {
        x: 24; y: 12; width: 1872; height: 826
        ShapePath {
            strokeWidth: 5; strokeColor: Estilo.texto; fillColor: "#F2F2F2"
            startX: 0; startY: 200
            PathLine { x: 936; y: 16 }
            PathLine { x: 1872; y: 200 }
            PathLine { x: 1872; y: 826 }
            PathLine { x: 0; y: 826 }
            PathLine { x: 0; y: 200 }
        }
    }

    // Tubería principal y bomba
    Rectangle { x: 200; y: 290; width: 1630; height: 14; color: "#1F5FA8" }
    Rectangle {
        x: 105; y: 220; width: 152; height: 152; radius: 76
        color: Estilo.verdeOk
        Text { anchors.centerIn: parent; text: "Bomba\nen marcha"; horizontalAlignment: Text.AlignHCenter
               font { pixelSize: 24; bold: true }; color: "white" }
    }

    // 4 columnas: tubería + válvula + sector
    Repeater {
        model: valvulas
        Item {
            x: 346 + 323 * index; y: 304; width: 274; height: 490
            Rectangle { x: 130; width: 14; height: 244; color: modelData[3] }
            Rectangle {
                x: 64; y: 44; width: 146; height: 84; radius: 8
                color: modelData[3]
                Text { anchors.centerIn: parent; text: "⧓ V" + (index + 1) + "\n" + modelData[0]
                       horizontalAlignment: Text.AlignHCenter; font { pixelSize: 24; bold: true }; color: "white" }
                TapHandler { enabled: index === 2; onTapped: panel.visible = !panel.visible }
            }
            Rectangle {
                y: 244; width: 274; height: 238; radius: 8
                color: modelData[3]
                Text { anchors.centerIn: parent
                       text: "Sector " + (index + 1) + "\n\n" + modelData[1] + "\n" + modelData[2]
                       horizontalAlignment: Text.AlignHCenter; font { pixelSize: 26; bold: true }; color: "white" }
            }
        }
    }

    // Panel de la válvula del sector 3
    Tarjeta {
        id: panel
        x: 1370; y: 120; width: 480; height: 270
        titulo: "Válvula sector 3"
        Fila { nombre: "Estado"; valor: "Alarma: atascada"; implicitHeight: 40 }
        Fila { nombre: "Posición"; valor: "No responde"; implicitHeight: 40 }
        Fila { nombre: "Modo"; valor: "Automático"; implicitHeight: 40 }
        RowLayout {
            Layout.fillWidth: true
            Boton { text: "Auto"; implicitHeight: 56; font.pixelSize: 22; Layout.fillWidth: true; Layout.preferredWidth: 1 }
            Boton { text: "Manual"; implicitHeight: 56; font.pixelSize: 22; Layout.fillWidth: true; Layout.preferredWidth: 1 }
            Boton { text: "Cerrar"; implicitHeight: 56; font.pixelSize: 22; Layout.fillWidth: true; Layout.preferredWidth: 1
                    fondo: Estilo.oscuro; texto: "white"; onClicked: confirmar.open() }
        }
    }

    // Confirmación de cierre de válvula (Popup modal)
    Popup {
        id: confirmar
        anchors.centerIn: Overlay.overlay
        width: 1100; height: 600
        modal: true
        padding: 0
        closePolicy: Popup.NoAutoClose
        background: null
        PanelConfirmar {
            anchors.fill: parent
            pregunta: "¿Cerrar la válvula del sector 3?"
            consecuencias: ["Se cortará el agua del sector 3 (suelo al 91 %)",
                            "El sector 3 no se regará hasta que se repare la válvula",
                            "La alarma pasará a «En revisión» y quedará registrada"]
            textoSi: "Sí, cerrar"
            onCancelar: confirmar.close()
            onAceptar: confirmar.close()
        }
    }
}
