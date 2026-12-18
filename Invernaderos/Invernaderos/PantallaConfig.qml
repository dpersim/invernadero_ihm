import QtQuick
import QtQuick.Layouts
import "estilo"

// Umbrales del modo automático. Los rangos de Ajuste impiden valores absurdos (p. ej. bajo cero)
Item {
    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 24
        spacing: 24

        RowLayout {
            Layout.fillWidth: true
            Layout.preferredHeight: 240
            spacing: 24
            Tarjeta {
                titulo: "Ventanas"
                Ajuste { texto: "Abrir por encima de"; valor: 30; unidad: "°C"; min: 15; max: 45 }
            }
            Tarjeta {
                titulo: "Malla de sombreo"
                Ajuste { texto: "Extender con radiación mayor de"; valor: 800; unidad: "W/m²"; min: 300; max: 1000; paso: 50 }
            }
            Tarjeta {
                titulo: "Calefacción"
                Ajuste { texto: "Mantener en:"; valor: 15; unidad: "°C"; min: 0; max: 30 }
            }
        }
        Tarjeta {
            titulo: "Riego"
            Ajuste { texto: "Regar con suelo por debajo de"; valor: 35; unidad: "%"; min: 0; max: 100; paso: 5 }
            Item { Layout.fillHeight: true }
            Boton { text: "+ Añadir franja horaria"; Layout.fillWidth: true }
        }
        RowLayout {
            spacing: 24
            Boton {
                text: "Cancelar"; fondo: Estilo.rojo; texto: "white"
                Layout.preferredWidth: 220; implicitHeight: 80
                onClicked: Navegacion.ir(2)
            }
            Boton {
                text: "Guardar y aplicar"; fondo: Estilo.oscuro; texto: "white"
                Layout.preferredWidth: 300; implicitHeight: 80
                onClicked: Navegacion.ir(2)
            }
            Text { text: "El control manual vuelve a automático a las 2 h."; font.pixelSize: 24; color: "#555555" }
        }
    }
}
