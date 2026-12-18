import QtQuick
import QtQuick.Layouts
import "estilo"

// Estructura de la app: cabecera + pantalla activa + barra de navegación
Item {
    readonly property int s: Navegacion.seccion
    readonly property bool simple: s === 4 || s === 5          // sin aviso ni barra
    readonly property bool porInv: s === 2 || s >= 6           // sin "Vista general"

    Cabecera {
        id: cab
        width: parent.width
        titulo: ["", "", "", "Registro de alarmas", "Alarma activa", "Confirmar acción", "", ""][s]
        modelo: s >= 3 && s <= 5 ? []
              : porInv ? ["Invernadero 1", "Invernadero 2", "Invernadero 3"]
                       : ["Vista general", "Invernadero 1", "Invernadero 2", "Invernadero 3"]
        base: porInv ? 1 : 0
        alarma: !simple
        estado: s === 2 ? "Mixto: 1 en manual" : "Modo automático"
    }

    StackLayout {
        currentIndex: s
        anchors {
            left: parent.left; right: parent.right
            top: cab.bottom
            bottom: nav.visible ? nav.top : parent.bottom
        }
        PantallaDatos { }
        PantallaHistoricos { }
        PantallaAcciones { }
        PantallaAlarmas { }
        PantallaAlarmaActiva { }
        PantallaConfirmar { }
        PantallaConfig { }
        PantallaEsquema { }
    }

    BarraNav {
        id: nav
        visible: !simple
        anchors { left: parent.left; right: parent.right; bottom: parent.bottom }
    }
}
