import QtQuick
import QtQuick.Layouts
import "estilo"

// Registro de alarmas. Prioridad: rojo = crítica · naranja = alta · amarillo = media
Item {
    // [texto, estado, nivel de color]
    readonly property var registro: [
        ["Hoy 07:31 · Crítica · Inv. 2 temperatura alta", "Activa", 2],
        ["Hoy 07:05 · Alta · Inv. 3 aspersores S3", "Activa", 1],
        ["Hoy 06:50 · Media · Inv. 1 sensor S4 sin datos", "En revisión", 3],
        ["12/12 04:10 · Crítica · Inv. 1 helada", "Resuelta · Agricultor 1", 0],
        ["10/12 18:02 · Alta · Bomba averiada", "Resuelta · Mantenimiento", 0],
        ["08/12 11:40 · Alta · Corte de agua", "Resuelta · Agricultor 2", 0]
    ]

    Tarjeta {
        anchors.fill: parent
        anchors.margins: 24
        titulo: "Alarmas y eventos"
        Repeater {
            model: registro
            Fila {
                nombre: modelData[0]; valor: modelData[1]; nivel: modelData[2]
                implicitHeight: 64
                TapHandler {                           // las dos activas abren su detalle
                    enabled: index < 2
                    onTapped: index === 0 ? Navegacion.ir(4, 2) : Navegacion.ir(7, 3)
                }
            }
        }
        Item { Layout.fillHeight: true }
    }
}
