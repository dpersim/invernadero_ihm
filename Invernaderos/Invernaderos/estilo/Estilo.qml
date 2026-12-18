pragma Singleton
import QtQuick

// Paleta de colores de toda la aplicación (la del PDF de paneles táctiles)
QtObject {
    readonly property color fondo: "#D9D9D9"
    readonly property color tarjeta: "#EEEEEE"
    readonly property color texto: "#1E1E1E"
    readonly property color boton: "#D9D9D9"
    readonly property color oscuro: "#3A3A3A"
    readonly property color barra: "#BDBDBD"
    readonly property color rojo: "#B3261E"
    readonly property color naranja: "#F28C00"
    readonly property color amarillo: "#F5D000"
    readonly property color verde: "#1E4D1F"
    readonly property color verdeOk: "#2E7D32"
    readonly property color gris: "#6B6B6B"
    readonly property color azul: "#6F88B9"
    readonly property var serie: ["#1F3A8A", "#B3261E", "#5B7FCC"]   // Inv. 1, 2, 3
}
