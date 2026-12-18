import QtQuick
import QtQuick.Layouts
import QtCharts
import "estilo"

// Gráfica con QtCharts: una línea por invernadero (datos = [[inv1], [inv2], [inv3]])
Tarjeta {
    property var datos: []
    property real minY: 0
    property real maxY: 100

    ChartView {
        id: cv
        Layout.fillWidth: true
        Layout.fillHeight: true
        legend.visible: false
        antialiasing: true
        backgroundColor: "transparent"
        margins { left: 0; right: 0; top: 0; bottom: 0 }

        ValueAxis { id: ejeX; min: 0; max: 5; labelsVisible: false; gridVisible: false }
        ValueAxis { id: ejeY; min: minY; max: maxY }

        Component.onCompleted: datos.forEach((d, i) => {
            var s = createSeries(ChartView.SeriesTypeLine, "Inv. " + (i + 1), ejeX, ejeY)
            s.color = Estilo.serie[i]
            s.width = 4
            s.style = [Qt.SolidLine, Qt.DashLine, Qt.DotLine][i]
            d.forEach((y, x) => s.append(x, y))
        })
    }
    RowLayout {
        Layout.fillWidth: true
        Text { text: "Ayer 21:00"; font.pixelSize: 18; color: "#555555" }
        Item { Layout.fillWidth: true }
        Text { text: "Hoy 07:31"; font.pixelSize: 18; color: "#555555" }
    }
}
