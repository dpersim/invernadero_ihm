import QtQuick
import QtQuick.Layouts
import "estilo"

// Alarma crítica: dónde, causa, consecuencia y qué hacer
Item {
    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 24
        spacing: 24

        Tarjeta {
            nivel: 2
            Text { text: "⚠ Crítica · Temperatura muy alta"; font { pixelSize: 44; bold: true }; color: Estilo.rojo }
            Text {
                text: "Dónde: Invernadero 2 (pimiento) · desde las 07:31\n"
                    + "Causa: 38,4 °C (máximo 30 °C) con las ventanas cerradas\n"
                    + "Consecuencia: estrés térmico y pérdida de cosecha"
                font.pixelSize: 30
                lineHeight: 1.3
                color: Estilo.texto
            }
            Text {
                text: "Qué hacer\n1. Abrir las ventanas cenitales\n2. Extender la malla de sombreo\n3. Comprobar en 10 min que la temperatura baja"
                Layout.topMargin: 50
                font { pixelSize: 30; bold: true }
                lineHeight: 1.3
                color: Estilo.texto
            }
            Item { Layout.fillHeight: true }
        }
        RowLayout {
            Layout.fillWidth: true
            spacing: 24
            Boton {
                text: "Reconocer (silenciar)"; fondo: Estilo.tarjeta
                Layout.fillWidth: true; Layout.preferredWidth: 1; implicitHeight: 110
                onClicked: Navegacion.ir(3)
            }
            Boton {
                text: "Ver histórico"; fondo: Estilo.tarjeta
                Layout.fillWidth: true; Layout.preferredWidth: 1; implicitHeight: 110
                onClicked: Navegacion.ir(1, 2)
            }
            Boton {
                text: "Abrir ventanas"; fondo: Estilo.azul; texto: "white"
                Layout.fillWidth: true; Layout.preferredWidth: 1; implicitHeight: 110
                onClicked: Navegacion.ir(5)
            }
        }
    }
}
