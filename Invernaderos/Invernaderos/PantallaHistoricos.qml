import QtQuick
import QtQuick.Layouts
import "estilo"

Item {
    id: h
    property int rango: 0                         // 0 = 24 h · 1 = 7 días · 2 = 30 días
    readonly property int inv: Navegacion.inv
    readonly property int k: Math.max(inv, 1) - 1 // índice 0..2 del invernadero

    // Datos de ejemplo
    readonly property var actual: [24.1, 38.4, 25.0]
    readonly property var suelo: [[43, 41, 42, 42], [36, 34, 37, 33], [40, 38, 91, 36]]
    function temp() {
        var v = actual[k]
        return inv === 2 ? [24, 24, 24, 30, 35, v] : [v - 1.2, v - 1, v - 0.7, v - 0.4, v - 0.2, v]
    }
    function sector(s) {
        var v = suelo[k][s]
        return inv === 3 && s === 2 ? [42, 42, 42, 60, 80, v] : [v + 2, v + 1.5, v + 1, v + 0.5, v + 0.2, v]
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 24
        spacing: 16

        RowLayout {
            spacing: 12
            Repeater {
                model: ["24 h", "7 días", "30 días"]
                Boton {
                    text: modelData
                    Layout.preferredWidth: 150
                    fondo: h.rango === index ? Estilo.oscuro : "transparent"
                    texto: h.rango === index ? "white" : Estilo.texto
                    onClicked: h.rango = index
                }
            }
            Rectangle {                           // leyenda (solo en vista general)
                visible: h.inv === 0
                implicitWidth: 480; implicitHeight: 64
                color: Estilo.tarjeta
                border { width: 2; color: Estilo.texto }
                Row {
                    anchors.centerIn: parent
                    spacing: 30
                    Repeater {
                        model: ["— Inv. 1", "- - Inv. 2", "··· Inv. 3"]
                        Text { text: modelData; color: Estilo.serie[index]; font { pixelSize: 24; bold: true } }
                    }
                }
            }
            Item { Layout.fillWidth: true }
        }

        // Vista general: 4 gráficas con los 3 invernaderos (QtCharts)
        GridLayout {
            visible: h.inv === 0
            columns: 2
            columnSpacing: 24
            rowSpacing: 24
            Layout.fillWidth: true
            Layout.fillHeight: true
            GraficaCharts {
                titulo: "Temperatura (°C)"; minY: 15; maxY: 45
                datos: [[22.5, 23, 23.5, 24, 24.5, 25], [22.5, 22.5, 22.5, 28, 34, 40], [22.5, 24, 25, 26, 26.5, 27]]
            }
            GraficaCharts {
                titulo: "Humedad interior (%)"; minY: 0; maxY: 100
                datos: [[81, 80.5, 80, 79.5, 79, 78.5], [80, 80, 80, 70, 45, 20], [82.5, 82, 81.5, 81, 80.8, 80.5]]
            }
            GraficaCharts {
                titulo: "Humedad del suelo (%)"; minY: 15; maxY: 45
                datos: [[28.5, 28, 28, 27.8, 27.5, 27.3], [27, 26.8, 26.5, 26.4, 26.2, 26], [27, 27, 27.2, 31, 35, 39]]
            }
            GraficaCharts {
                titulo: "Radiación (W/m²)"; minY: 0; maxY: 1000
                datos: [[0, 40, 180, 420, 660, 890], [0, 35, 160, 380, 600, 800], [0, 40, 170, 400, 640, 870]]
            }
        }

        // Detalle de un invernadero: temperatura + 4 sectores (QtGraphs)
        ColumnLayout {
            visible: h.inv > 0
            spacing: 24
            Layout.fillWidth: true
            Layout.fillHeight: true
            GraficaGraphs {
                Layout.fillHeight: false
                Layout.preferredHeight: 300
                titulo: "Temperatura interior · umbral 15–30 °C · actual " + h.actual[h.k].toFixed(1).replace(".", ",")
                datos: h.temp(); minY: 10; maxY: 45; umbral: 30
                trazo: h.inv === 2 ? Estilo.rojo : Estilo.serie[0]
            }
            GridLayout {
                columns: 2
                columnSpacing: 24
                rowSpacing: 24
                Layout.fillWidth: true
                Layout.fillHeight: true
                Repeater {
                    model: 4
                    GraficaGraphs {
                        titulo: "Suelo sector " + (index + 1) + " (%)"
                        datos: h.sector(index); minY: 0; maxY: 100
                        trazo: h.inv === 3 && index === 2 ? Estilo.naranja : Estilo.serie[0]
                    }
                }
            }
        }
    }
}
