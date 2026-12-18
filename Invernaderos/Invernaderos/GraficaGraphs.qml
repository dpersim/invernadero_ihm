import QtQuick
import QtQuick.Layouts
import QtGraphs
import "estilo"

// Gráfica con QtGraphs: una línea (datos = [valores]) y, opcionalmente, una línea de umbral
Tarjeta {
    property var datos: []
    property real minY: 0
    property real maxY: 100
    property real umbral: -1          // < 0 = sin umbral
    property color trazo: Estilo.serie[0]
    property bool listo: false

    function pintar() {
        linea.clear()
        datos.forEach((y, x) => linea.append(x, y))
    }
    onDatosChanged: if (listo) pintar()
    Component.onCompleted: { listo = true; pintar() }

    GraphsView {
        Layout.fillWidth: true
        Layout.fillHeight: true
        axisX: ValueAxis { min: 0; max: 5; labelsVisible: false }
        axisY: ValueAxis { min: minY; max: maxY }
        theme: GraphsTheme { backgroundVisible: false; plotAreaBackgroundVisible: false }

        LineSeries { id: linea; color: trazo; width: 4 }
        LineSeries {
            visible: umbral >= 0
            color: Estilo.texto
            width: 2
            Component.onCompleted: { append(0, umbral); append(5, umbral) }
        }
    }
    RowLayout {
        Layout.fillWidth: true
        Text { text: "Ayer 21:00"; font.pixelSize: 18; color: "#555555" }
        Item { Layout.fillWidth: true }
        Text { text: "Hoy 07:31"; font.pixelSize: 18; color: "#555555" }
    }
}
