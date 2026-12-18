pragma Singleton
import QtQuick

// Estado de navegación compartido (sin lógica de negocio)
// seccion: 0 Datos · 1 Históricos · 2 Acciones · 3 Alarmas · 4 Alarma activa
//          5 Confirmar ventanas · 6 Configuración · 7 Esquema bombas y válvulas
// inv: 0 = vista general, 1..3 = invernadero
QtObject {
    property string rol: ""          // "" = sesión cerrada
    property int seccion: 0
    property int inv: 0

    function ir(s, i) { seccion = s; if (i !== undefined) inv = i }
    function cerrar() { rol = ""; seccion = 0; inv = 0 }
}
