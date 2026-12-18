import QtQuick
import "estilo"

// Segunda pantalla de confirmación: abrir ventanas del invernadero 2
Item {
    PanelConfirmar {
        anchors.centerIn: parent
        width: 1350
        height: 700
        pregunta: "¿Abrir las ventanas del Invernadero 2?"
        consecuencias: ["Entrará aire exterior (34,2 °C, 31 % HR)",
                        "Bajará la humedad interior",
                        "Las ventanas pasarán a manual (vuelven a automático a las 2 h)"]
        textoSi: "Sí, abrir ventanas"
        onCancelar: Navegacion.ir(4)
        onAceptar: Navegacion.ir(2, 2)
    }
}
