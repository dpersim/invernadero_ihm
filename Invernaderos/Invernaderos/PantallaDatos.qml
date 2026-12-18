import QtQuick
import QtQuick.Layouts
import "estilo"

// Vista general (3 tarjetas + exterior) o detalle de un invernadero.
// Cada tarjeta = [título, nivel, [[nombre, valor, nivel], ...]]
Item {
    readonly property int inv: Navegacion.inv

    readonly property var ext: [["Temp. exterior", "34,2 °C", 0], ["Humedad ext.", "31 %", 0], ["Radiación", "890 W/m²", 0]]
    readonly property var equipos: [["Bomba", "Parada", 0], ["Válvulas S1–S4", "Cerradas", 0], ["Ventanas", "Cerradas", 0],
                                    ["Calefacción", "Apagada", 0], ["Malla sombreo", "Recogida", 0]]
    function clima(t, h, n) { return [["Temp. interior", t, n], ["Humedad int.", h, 0]].concat(ext) }
    function suelo(a, b, c, d, n) { return [["Sector 1", a, 0], ["Sector 2", b, 0], ["Sector 3", c, n], ["Sector 4", d, 0]] }

    readonly property var general: [
        ["Invernadero 1 · Tomate", 0, [["Temp. interior", "24,1 °C", 0], ["Humedad aire", "65 %", 0], ["Humedad suelo", "42 %", 0],
                                      ["Ventanas", "Cerradas", 0], ["Riego", "Parado", 0]]],
        ["Invernadero 2 · Pimiento", 2, [["Temp. interior", "38,4 °C", 2], ["Humedad aire", "48 %", 0], ["Humedad suelo", "35 %", 0],
                                        ["Ventanas", "Cerradas", 0], ["Riego", "Parado", 0]]],
        ["Invernadero 3 · Tomate", 1, [["Temp. interior", "25,0 °C", 0], ["Humedad aire", "68 %", 0], ["Humedad suelo", "Sector 3: 91 %", 1],
                                      ["Ventanas", "Abiertas", 0], ["Riego", "Avería S3", 1]]]
    ]
    readonly property var detalle: [
        [["Clima", 0, clima("24,1 °C", "65 %", 0)], ["Humedad del suelo", 0, suelo("43 %", "41 %", "42 %", "42 %", 0)], ["Equipos", 0, equipos]],
        [["Clima", 0, clima("▲ 38,4 °C", "48 %", 2)], ["Humedad del suelo", 0, suelo("36 %", "34 %", "37 %", "33 %", 0)], ["Equipos", 0, equipos]],
        [["Clima", 0, clima("25,0 °C", "68 %", 0)], ["Humedad del suelo", 0, suelo("40 %", "38 %", "▲ 91 %", "36 %", 1)],
         ["Equipos", 0, [["Bomba", "En marcha", 0], ["Válvulas S1–S4", "S3 atascada", 1], ["Ventanas", "Abiertas", 0],
                         ["Calefacción", "Apagada", 0], ["Malla sombreo", "Recogida", 0]]]]
    ]

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 24
        spacing: 24

        RowLayout {
            Layout.fillWidth: true
            Layout.preferredHeight: inv === 0 ? 420 : 450
            spacing: 24
            Repeater {
                model: inv === 0 ? general : detalle[inv - 1]
                Tarjeta {
                    titulo: modelData[0]
                    nivel: modelData[1]
                    Repeater {
                        model: modelData[2]
                        Fila { nombre: modelData[0]; valor: modelData[1]; nivel: modelData[2] }
                    }
                }
            }
        }
        Tarjeta {
            visible: inv === 0
            titulo: "Exterior"
            Layout.fillHeight: false
            Layout.preferredHeight: 160
            Text { text: "34,2 °C · 31 % HR · 890 W/m²"; font.pixelSize: 26; color: Estilo.texto }
        }
        Item { Layout.fillHeight: true }
    }
}
