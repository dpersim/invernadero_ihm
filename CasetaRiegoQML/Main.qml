import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: ventana
    visible: true
    width: 1024
    height: 600
    minimumWidth: 1024
    minimumHeight: 600
    title: "Panel Táctil - Caseta de Riego (1024×600)"
    color: "#F4F6F5"

    // Estado visual para el corte preventivo de la válvula S3 desde el prototipo
    property bool valvulaS3Cerrada: false

    // Paleta coherente con la app de escritorio
    readonly property color colHeader: "#263238"
    readonly property color colBg: "#F4F6F5"
    readonly property color colCard: "#FFFFFF"
    readonly property color colBorder: "#CFD8DC"
    readonly property color colText: "#1E293B"
    readonly property color colMuted: "#546E7A"
    readonly property color colGreen: "#2E7D32"
    readonly property color colGreenDark: "#1B5E20"
    readonly property color colSlate: "#37474F"
    readonly property color colSlateDark: "#263238"
    readonly property color colRed: "#C62828"
    readonly property color colRedLight: "#FFEBEE"
    readonly property color colAmber: "#EF6C00"
    readonly property color colAmberLight: "#FFF3E0"

    // =========================================================================
    // ENCABEZADO COMÚN (adaptado a 1024 px de ancho)
    // =========================================================================
    component AppHeader: Rectangle {
        property bool showCombo: true
        signal backClicked()
        signal alarmSelected(int alarmIndex)

        Layout.fillWidth: true
        height: 60
        color: ventana.colHeader
        border.color: "#1C252A"
        border.width: 1

        RowLayout {
            anchors.fill: parent
            anchors.margins: 10
            spacing: 10

            Button {
                id: btnVolver
                text: "← Volver"
                Layout.preferredHeight: 40
                background: Rectangle {
                    radius: 8
                    color: btnVolver.pressed ? "#455A64" : "#37474F"
                    border.color: "#546E7A"
                }
                contentItem: Text {
                    text: btnVolver.text
                    color: "white"
                    font.bold: true
                    font.pixelSize: 13
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    leftPadding: 10
                    rightPadding: 10
                }
                onClicked: backClicked()
            }

            ComboBox {
                visible: showCombo
                Layout.preferredWidth: 245
                Layout.preferredHeight: 40
                model: ctrl.greenhouseNames
                currentIndex: ctrl.currentGreenhouse
                onActivated: ctrl.currentGreenhouse = currentIndex
            }

            Item { Layout.fillWidth: true }

            // Apartado de alarmas con punto contador y desplegable interactivo
            Item {
                Layout.preferredWidth: Math.min(alarmBtn.implicitWidth + 14, 520)
                Layout.preferredHeight: 40

                Button {
                    id: alarmBtn
                    width: parent.width - 10
                    height: 40
                    text: ctrl.activeAlarms.length > 0
                          ? "⚠ " + ctrl.activeAlarms[0].summary
                          : "Sin alarmas activas"
                    background: Rectangle {
                        radius: 8
                        color: ctrl.activeAlarms.length > 0 ? ventana.colRed : ventana.colGreen
                    }
                    contentItem: Text {
                        text: alarmBtn.text
                        color: "white"
                        font.bold: true
                        font.pixelSize: 12
                        elide: Text.ElideRight
                        verticalAlignment: Text.AlignVCenter
                        leftPadding: 10
                        rightPadding: 20
                    }
                    onClicked: {
                        if (ctrl.activeAlarms.length > 0)
                            alarmMenu.open()
                    }
                }

                // Punto contador cuando hay más de una alarma activa
                Rectangle {
                    visible: ctrl.activeAlarms.length > 1
                    width: 22
                    height: 22
                    radius: 11
                    color: "#8E0000"
                    border.color: "white"
                    border.width: 2
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.topMargin: -4

                    Text {
                        anchors.centerIn: parent
                        text: ctrl.activeAlarms.length
                        color: "white"
                        font.bold: true
                        font.pixelSize: 11
                    }
                }

                Menu {
                    id: alarmMenu
                    y: alarmBtn.height + 4
                    width: Math.min(Math.max(alarmBtn.width, 410), 540)
                    x: alarmBtn.width - width

                    Repeater {
                        model: ctrl.activeAlarms
                        MenuItem {
                            text: "⚠ " + modelData.summary + "  →  Ver solución"
                            onTriggered: alarmSelected(index)
                        }
                    }
                }
            }
        }
    }

    // =========================================================================
    // TARJETA DE ACTUADOR (Auto / Manual + botón con confirmación)
    // =========================================================================
    component ActuatorCard: Rectangle {
        id: cardRoot
        property string title: ""
        property string keyName: ""
        property bool isAuto: true
        property bool isOn: false
        property string textOn: "Activar"
        property string textOff: "Desactivar"
        property string stateOn: "Activo"
        property string stateOff: "Parado"
        signal actionRequested()

        radius: 12
        color: ventana.colCard
        border.color: ventana.colBorder
        Layout.fillWidth: true
        Layout.fillHeight: true

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 12
            spacing: 8

            Label {
                text: cardRoot.title
                font.pixelSize: 16
                font.bold: true
                color: ventana.colText
            }

            Label {
                text: "Estado: " + (cardRoot.isOn ? cardRoot.stateOn : cardRoot.stateOff)
                      + " (" + (cardRoot.isAuto ? "Auto" : "Manual") + ")"
                color: ventana.colMuted
                font.pixelSize: 12
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 8

                Button {
                    id: btnAuto
                    Layout.fillWidth: true
                    Layout.preferredHeight: 38
                    text: "Auto"
                    background: Rectangle {
                        radius: 8
                        color: cardRoot.isAuto ? ventana.colGreen : "#ECEFF1"
                    }
                    contentItem: Text {
                        text: btnAuto.text
                        color: cardRoot.isAuto ? "white" : "#37474F"
                        font.bold: true
                        font.pixelSize: 13
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                    onClicked: ctrl.setActuatorMode(cardRoot.keyName, true)
                }

                Button {
                    id: btnManual
                    Layout.fillWidth: true
                    Layout.preferredHeight: 38
                    text: "Manual"
                    background: Rectangle {
                        radius: 8
                        color: !cardRoot.isAuto ? ventana.colAmber : "#ECEFF1"
                    }
                    contentItem: Text {
                        text: btnManual.text
                        color: !cardRoot.isAuto ? "white" : "#37474F"
                        font.bold: true
                        font.pixelSize: 13
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                    onClicked: ctrl.setActuatorMode(cardRoot.keyName, false)
                }
            }

            Button {
                id: btnAction
                Layout.fillWidth: true
                Layout.preferredHeight: 42
                enabled: !cardRoot.isAuto
                text: cardRoot.isOn ? cardRoot.textOff : cardRoot.textOn
                background: Rectangle {
                    radius: 8
                    color: !btnAction.enabled ? "#CFD8DC" : (cardRoot.isOn ? ventana.colRed : ventana.colGreen)
                }
                contentItem: Text {
                    text: btnAction.text
                    color: btnAction.enabled ? "white" : "#78909C"
                    font.bold: true
                    font.pixelSize: 14
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                }
                onClicked: cardRoot.actionRequested()
            }
        }
    }

    // =========================================================================
    // GRÁFICO LINEAL (para la Vista general de Ver Datos)
    // =========================================================================
    component LinearChartCard: Rectangle {
        id: chartRoot
        property string chartTitle: ""
        property string unit: ""
        property string paramKey: ""
        property real minVal: 0
        property real maxVal: 100

        radius: 10
        color: ventana.colCard
        border.color: ventana.colBorder
        Layout.fillWidth: true
        Layout.fillHeight: true

        onVisibleChanged: if (visible) canvas.requestPaint()
        Component.onCompleted: canvas.requestPaint()

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 10
            spacing: 4

            Label {
                text: chartRoot.chartTitle + " (" + chartRoot.unit + ")"
                font.bold: true
                font.pixelSize: 14
                color: ventana.colText
            }

            Canvas {
                id: canvas
                Layout.fillWidth: true
                Layout.fillHeight: true
                onWidthChanged: requestPaint()
                onHeightChanged: requestPaint()

                onPaint: {
                    var ctx = getContext("2d")
                    ctx.clearRect(0, 0, width, height)

                    var left = 36, right = 12, top = 8, bottom = 20
                    var w = width - left - right
                    var h = height - top - bottom
                    if (w <= 0 || h <= 0) return

                    ctx.strokeStyle = "#ECEFF1"
                    ctx.lineWidth = 1
                    ctx.fillStyle = "#546E7A"
                    ctx.font = "10px sans-serif"

                    for (var i = 0; i <= 4; i++) {
                        var y = top + (h * i) / 4
                        ctx.beginPath()
                        ctx.moveTo(left, y)
                        ctx.lineTo(left + w, y)
                        ctx.stroke()
                        var val = Math.round(chartRoot.maxVal - ((chartRoot.maxVal - chartRoot.minVal) * i) / 4)
                        ctx.fillText(val, 2, y + 3)
                    }

                    ctx.fillText("Ayer 21:00", left, height - 3)
                    ctx.fillText("02:00", left + w / 2 - 14, height - 3)
                    ctx.fillText("Hoy 07:31", left + w - 48, height - 3)

                    var series = ctrl.getChartSeries(chartRoot.paramKey)
                    var colors = ["#2E7D32", "#C62828", "#1565C0"]

                    for (var s = 0; s < series.length; s++) {
                        var pts = series[s]
                        if (pts.length < 2) continue
                        ctx.strokeStyle = colors[s % colors.length]
                        ctx.lineWidth = 2.2
                        ctx.beginPath()
                        for (var p = 0; p < pts.length; p++) {
                            var px = left + (p / (pts.length - 1)) * w
                            var norm = (pts[p] - chartRoot.minVal) / (chartRoot.maxVal - chartRoot.minVal)
                            var py = top + h - Math.max(0, Math.min(1, norm)) * h
                            if (p === 0) ctx.moveTo(px, py)
                            else ctx.lineTo(px, py)
                        }
                        ctx.stroke()
                    }
                }
            }
        }
    }

    // =========================================================================
    // NAVEGACIÓN PRINCIPAL CON StackView
    // =========================================================================
    StackView {
        id: stack
        anchors.fill: parent
        initialItem: vistaInicio
    }

    // -------------------------------------------------------------------------
    // PANTALLA 1: INICIO (dos botones ocupando toda la pantalla 1024×600)
    // -------------------------------------------------------------------------
    Component {
        id: vistaInicio
        Rectangle {
            color: ventana.colBg

            RowLayout {
                anchors.fill: parent
                anchors.margins: 20
                spacing: 20

                Button {
                    id: btnInicioAcciones
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    background: Rectangle {
                        radius: 18
                        color: btnInicioAcciones.pressed ? ventana.colGreenDark : ventana.colGreen
                    }
                    contentItem: Text {
                        text: "ACCIONES"
                        color: "white"
                        font.pixelSize: 38
                        font.bold: true
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                    onClicked: stack.push(vistaAcciones)
                }

                Button {
                    id: btnInicioDatos
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    background: Rectangle {
                        radius: 18
                        color: btnInicioDatos.pressed ? ventana.colSlateDark : ventana.colSlate
                    }
                    contentItem: Text {
                        text: "VER DATOS"
                        color: "white"
                        font.pixelSize: 38
                        font.bold: true
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                    onClicked: stack.push(vistaDatos)
                }
            }
        }
    }

    // -------------------------------------------------------------------------
    // PANTALLA 2: ACCIONES
    // -------------------------------------------------------------------------
    Component {
        id: vistaAcciones
        Rectangle {
            color: ventana.colBg

            ColumnLayout {
                anchors.fill: parent
                spacing: 0

                AppHeader {
                    onBackClicked: stack.pop()
                    onAlarmSelected: function(idx) {
                        stack.push(vistaDetalleAlarma, { alarmIndex: idx })
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.margins: 14
                    spacing: 12

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 12

                        Button {
                            id: btnAutoCfg
                            Layout.fillWidth: true
                            Layout.preferredHeight: 74
                            background: Rectangle {
                                radius: 12
                                color: btnAutoCfg.pressed ? ventana.colGreenDark : ventana.colGreen
                            }
                            contentItem: Text {
                                text: "Configurar modo automático\n(Umbrales y franjas horarias de riego)"
                                color: "white"
                                font.pixelSize: 16
                                font.bold: true
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            onClicked: stack.push(vistaAutoConfig)
                        }

                        Button {
                            id: btnBombas
                            Layout.fillWidth: true
                            Layout.preferredHeight: 74
                            background: Rectangle {
                                radius: 12
                                color: btnBombas.pressed ? ventana.colSlateDark : ventana.colSlate
                            }
                            contentItem: Text {
                                text: "Estado de bombas y válvulas\n(Esquema hidráulico por sectores)"
                                color: "white"
                                font.pixelSize: 16
                                font.bold: true
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            onClicked: stack.push(vistaBombasValvulas)
                        }
                    }

                    GridLayout {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        columns: 2
                        rowSpacing: 12
                        columnSpacing: 12

                        ActuatorCard {
                            title: "Ventanas cenitales"
                            keyName: "ventanas"
                            isAuto: ctrl.ventanasAuto
                            isOn: ctrl.ventanasOn
                            textOn: "Abrir"
                            textOff: "Cerrar"
                            stateOn: "Abiertas"
                            stateOff: "Cerradas"
                            onActionRequested: {
                                var abrir = !ctrl.ventanasOn
                                stack.push(vistaConfirmacion, {
                                    tituloAccion: (abrir ? "¿Abrir" : "¿Cerrar") + " las ventanas de " + ctrl.greenhouseNames[ctrl.currentGreenhouse] + "?",
                                    consecuencias: abrir
                                        ? ["Entrará aire exterior (34,2 °C, 31% HR).",
                                           "Bajará la humedad interior.",
                                           "Las ventanas permanecerán en modo manual (vuelven a automático a las 2 h)."]
                                        : ["Se detendrá la ventilación natural del invernadero.",
                                           "La temperatura interior puede subir si hay alta radiación.",
                                           "Las ventanas permanecerán en modo manual (vuelven a automático a las 2 h)."],
                                    textoConfirmar: abrir ? "Sí, abrir ventanas" : "Sí, cerrar ventanas",
                                    actuatorKey: "ventanas"
                                })
                            }
                        }

                        ActuatorCard {
                            title: "Malla de sombreo"
                            keyName: "malla"
                            isAuto: ctrl.mallaAuto
                            isOn: ctrl.mallaOn
                            textOn: "Extender"
                            textOff: "Recoger"
                            stateOn: "Extendida"
                            stateOff: "Recogida"
                            onActionRequested: {
                                var extender = !ctrl.mallaOn
                                stack.push(vistaConfirmacion, {
                                    tituloAccion: (extender ? "¿Extender" : "¿Recoger") + " la malla de sombreo de " + ctrl.greenhouseNames[ctrl.currentGreenhouse] + "?",
                                    consecuencias: extender
                                        ? ["Se reducirá la radiación solar directa sobre el cultivo.",
                                           "Disminuirá progresivamente la temperatura interior.",
                                           "La malla quedará en modo manual durante 2 h."]
                                        : ["Aumentará la entrada de radiación solar al cultivo.",
                                           "La malla quedará en modo manual durante 2 h."],
                                    textoConfirmar: extender ? "Sí, extender malla" : "Sí, recoger malla",
                                    actuatorKey: "malla"
                                })
                            }
                        }

                        ActuatorCard {
                            title: "Calefacción"
                            keyName: "calefaccion"
                            isAuto: ctrl.calefaccionAuto
                            isOn: ctrl.calefaccionOn
                            textOn: "Encender"
                            textOff: "Apagar"
                            stateOn: "Encendida"
                            stateOff: "Apagada"
                            onActionRequested: {
                                var encender = !ctrl.calefaccionOn
                                stack.push(vistaConfirmacion, {
                                    tituloAccion: (encender ? "¿Encender" : "¿Apagar") + " la calefacción de " + ctrl.greenhouseNames[ctrl.currentGreenhouse] + "?",
                                    consecuencias: encender
                                        ? ["Se iniciará el calentamiento inmediato del invernadero.",
                                           "Incrementará el consumo energético mientras esté activa.",
                                           "La calefacción quedará en modo manual (vuelve a automático a las 2 h)."]
                                        : ["Se detendrá el aporte de calor al invernadero.",
                                           "Si baja la temperatura nocturna no se activará hasta volver a modo automático."],
                                    textoConfirmar: encender ? "Sí, encender calefacción" : "Sí, apagar calefacción",
                                    actuatorKey: "calefaccion"
                                })
                            }
                        }

                        ActuatorCard {
                            title: "Riego"
                            keyName: "riego"
                            isAuto: ctrl.riegoAuto
                            isOn: ctrl.riegoOn
                            textOn: "Regar"
                            textOff: "Parar"
                            stateOn: "Regando"
                            stateOff: "Parado"
                            onActionRequested: {
                                var regar = !ctrl.riegoOn
                                stack.push(vistaConfirmacion, {
                                    tituloAccion: (regar ? "¿Iniciar" : "¿Detener") + " el riego en " + ctrl.greenhouseNames[ctrl.currentGreenhouse] + "?",
                                    consecuencias: regar
                                        ? ["Se activará la bomba principal y los aspersores de los sectores habilitados.",
                                           "Subirá la humedad del suelo en todas las parcelas activas.",
                                           "El riego permanecerá en modo manual (vuelve a automático a las 2 h)."]
                                        : ["Se cortará el suministro de agua en los sectores activos.",
                                           "La bomba principal se detendrá si no hay otros sectores demandando agua."],
                                    textoConfirmar: regar ? "Sí, iniciar riego" : "Sí, detener riego",
                                    actuatorKey: "riego"
                                })
                            }
                        }
                    }
                }
            }
        }
    }

    // -------------------------------------------------------------------------
    // PANTALLA 3: CONFIGURAR MODO AUTOMÁTICO (Diapositiva 7)
    // -------------------------------------------------------------------------
    Component {
        id: vistaAutoConfig
        Rectangle {
            color: ventana.colBg

            ColumnLayout {
                anchors.fill: parent
                spacing: 0

                AppHeader {
                    onBackClicked: stack.pop()
                    onAlarmSelected: function(idx) {
                        stack.push(vistaDetalleAlarma, { alarmIndex: idx })
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.margins: 18
                    spacing: 12

                    Label {
                        text: "Configuración del modo automático"
                        font.pixelSize: 20
                        font.bold: true
                        color: ventana.colText
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        color: ventana.colCard
                        radius: 12
                        border.color: ventana.colBorder
                        implicitHeight: formGrid.implicitHeight + 28

                        GridLayout {
                            id: formGrid
                            anchors.fill: parent
                            anchors.margins: 14
                            columns: 2
                            rowSpacing: 10
                            columnSpacing: 18

                            Label { text: "Abrir ventanas por encima de (°C):"; font.pixelSize: 14 }
                            SpinBox { id: sbVent; from: 10; to: 45; value: ctrl.umbralVentanas }

                            Label { text: "Extender malla con radiación mayor de (W/m²):"; font.pixelSize: 14 }
                            SpinBox { id: sbMalla; from: 200; to: 1200; stepSize: 50; value: ctrl.umbralMalla }

                            Label { text: "Mantener calefacción por encima de (°C):"; font.pixelSize: 14 }
                            SpinBox { id: sbCal; from: 5; to: 30; value: ctrl.umbralCalefaccion }

                            Label { text: "Regar con humedad del suelo menor de (%):"; font.pixelSize: 14 }
                            SpinBox { id: sbRiego; from: 10; to: 80; value: ctrl.umbralRiego }

                            Label { text: "Hora inicio riego (HH:MM):"; font.pixelSize: 14 }
                            TextField {
                                id: tfIni
                                text: ctrl.horaInicioRiego
                                placeholderText: "06:30"
                                validator: RegularExpressionValidator {
                                    regularExpression: /^([01]\d|2[0-3]):[0-5]\d$/
                                }
                            }

                            Label { text: "Hora fin riego (HH:MM):"; font.pixelSize: 14 }
                            TextField {
                                id: tfFin
                                text: ctrl.horaFinRiego
                                placeholderText: "07:00"
                                validator: RegularExpressionValidator {
                                    regularExpression: /^([01]\d|2[0-3]):[0-5]\d$/
                                }
                            }
                        }
                    }

                    Label {
                        visible: !tfIni.acceptableInput || !tfFin.acceptableInput
                        text: "Introduce un formato de hora válido (HH:MM, ej. 06:30)."
                        color: ventana.colRed
                        font.pixelSize: 12
                    }

                    Label {
                        text: "El control manual vuelve a automático transcurridas 2 h."
                        color: ventana.colMuted
                        font.pixelSize: 12
                    }

                    RowLayout {
                        Layout.alignment: Qt.AlignRight
                        spacing: 12

                        Button {
                            text: "Cancelar"
                            Layout.preferredHeight: 42
                            onClicked: stack.pop()
                        }

                        Button {
                            id: btnGuardar
                            text: "Guardar y aplicar"
                            Layout.preferredHeight: 42
                            enabled: tfIni.acceptableInput && tfFin.acceptableInput
                            background: Rectangle {
                                radius: 8
                                color: btnGuardar.enabled ? ventana.colGreen : "#CFD8DC"
                            }
                            contentItem: Text {
                                text: btnGuardar.text
                                color: btnGuardar.enabled ? "white" : "#78909C"
                                font.bold: true
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                                leftPadding: 16
                                rightPadding: 16
                            }
                            onClicked: {
                                if (ctrl.saveAutoConfig(sbVent.value, sbMalla.value, sbCal.value,
                                                        sbRiego.value, tfIni.text, tfFin.text)) {
                                    stack.pop()
                                }
                            }
                        }
                    }

                    Item { Layout.fillHeight: true }
                }
            }
        }
    }

    // -------------------------------------------------------------------------
    // PANTALLA 4: ESTADO DE BOMBAS Y VÁLVULAS (Diapositiva 8)
    // -------------------------------------------------------------------------
    Component {
        id: vistaBombasValvulas
        Rectangle {
            color: ventana.colBg

            ColumnLayout {
                anchors.fill: parent
                spacing: 0

                AppHeader {
                    onBackClicked: stack.pop()
                    onAlarmSelected: function(idx) {
                        stack.push(vistaDetalleAlarma, { alarmIndex: idx })
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.margins: 18
                    spacing: 14

                    Label {
                        text: "Esquema hidráulico por sectores — " + ctrl.greenhouseNames[ctrl.currentGreenhouse]
                        font.pixelSize: 19
                        font.bold: true
                        color: ventana.colText
                    }

                    Rectangle {
                        Layout.preferredWidth: 290
                        Layout.preferredHeight: 50
                        radius: 25
                        color: ventana.colGreen

                        Label {
                            anchors.centerIn: parent
                            text: "● Bomba principal: EN MARCHA"
                            color: "white"
                            font.bold: true
                            font.pixelSize: 14
                        }
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        height: 6
                        radius: 3
                        color: ventana.colSlate
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 14

                        Repeater {
                            model: ctrl.currentValves

                            Rectangle {
                                property bool esAlarmaActiva: modelData.hasAlarm && !ventana.valvulaS3Cerrada

                                Layout.fillWidth: true
                                Layout.preferredHeight: 190
                                radius: 14
                                color: esAlarmaActiva ? ventana.colRed : (modelData.hasAlarm ? "#546E7A" : modelData.color)
                                border.color: esAlarmaActiva ? "#7F0000" : "transparent"
                                border.width: esAlarmaActiva ? 3 : 0

                                Column {
                                    anchors.centerIn: parent
                                    spacing: 8

                                    Label {
                                        visible: esAlarmaActiva
                                        text: "⚠ SECTOR CON ALARMA"
                                        color: "#FFEB3B"
                                        font.bold: true
                                        font.pixelSize: 12
                                        anchors.horizontalCenter: parent.horizontalCenter
                                    }

                                    Label {
                                        text: esAlarmaActiva ? modelData.name : modelData.name.replace("⚠ ", "")
                                        color: "white"
                                        font.bold: true
                                        font.pixelSize: 17
                                        anchors.horizontalCenter: parent.horizontalCenter
                                    }

                                    Label {
                                        text: (modelData.hasAlarm && ventana.valvulaS3Cerrada)
                                              ? "Cerrada (En revisión)\nCorte preventivo aplicado"
                                              : modelData.state
                                        color: "white"
                                        font.pixelSize: 14
                                        horizontalAlignment: Text.AlignHCenter
                                        anchors.horizontalCenter: parent.horizontalCenter
                                    }

                                    Label {
                                        visible: esAlarmaActiva
                                        text: "[ Pulsar para corte preventivo ]"
                                        color: "#FFCDD2"
                                        font.pixelSize: 11
                                        font.bold: true
                                        anchors.horizontalCenter: parent.horizontalCenter
                                    }
                                }

                                MouseArea {
                                    anchors.fill: parent
                                    enabled: esAlarmaActiva
                                    cursorShape: esAlarmaActiva ? Qt.PointingHandCursor : Qt.ArrowCursor
                                    onClicked: {
                                        stack.push(vistaConfirmacion, {
                                            tituloAccion: "¿Cerrar la válvula del Sector 3?",
                                            consecuencias: [
                                                "Se cortará de inmediato el suministro de agua en el Sector 3.",
                                                "Se verificará la parada de flujo para evitar inundación (suelo al 91%).",
                                                "La incidencia pasará a estado «En revisión» hasta reparar los aspersores."
                                            ],
                                            textoConfirmar: "Sí, cerrar válvula",
                                            isValveClose: true
                                        })
                                    }
                                }
                            }
                        }
                    }

                    Item { Layout.fillHeight: true }
                }
            }
        }
    }

    // -------------------------------------------------------------------------
    // PANTALLA 5: VER DATOS (Vista general 2x2 o 6 Celdas interactivas)
    // -------------------------------------------------------------------------
    Component {
        id: vistaDatos
        Rectangle {
            color: ventana.colBg

            ColumnLayout {
                anchors.fill: parent
                spacing: 0

                AppHeader {
                    onBackClicked: stack.pop()
                    onAlarmSelected: function(idx) {
                        stack.push(vistaDetalleAlarma, { alarmIndex: idx })
                    }
                }

                // MODO A: VISTA GENERAL (4 gráficos lineales)
                ColumnLayout {
                    visible: ctrl.currentGreenhouse === 0
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.margins: 12
                    spacing: 8

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 16

                        Label {
                            text: "Vista general · Evolución de parámetros"
                            font.pixelSize: 16
                            font.bold: true
                            color: ventana.colText
                        }
                        Item { Layout.fillWidth: true }
                        Label { text: "■ Inv. 1"; color: "#2E7D32"; font.bold: true; font.pixelSize: 13 }
                        Label { text: "■ ⚠ Inv. 2"; color: "#C62828"; font.bold: true; font.pixelSize: 13 }
                        Label { text: "■ ⚠ Inv. 3"; color: "#1565C0"; font.bold: true; font.pixelSize: 13 }
                    }

                    GridLayout {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        columns: 2
                        rowSpacing: 10
                        columnSpacing: 10

                        LinearChartCard {
                            chartTitle: "Humedad del suelo"
                            unit: "%"
                            paramKey: "hum_soil"
                            minVal: 20
                            maxVal: 100
                        }
                        LinearChartCard {
                            chartTitle: "Temperatura"
                            unit: "°C"
                            paramKey: "temp"
                            minVal: 15
                            maxVal: 40
                        }
                        LinearChartCard {
                            chartTitle: "Humedad del ambiente"
                            unit: "%"
                            paramKey: "hum_air"
                            minVal: 30
                            maxVal: 80
                        }
                        LinearChartCard {
                            chartTitle: "Radiación"
                            unit: "W/m²"
                            paramKey: "radiacion"
                            minVal: 0
                            maxVal: 1000
                        }
                    }
                }

                // MODO B: INVERNADERO CONCRETO (6 celdas izquierda + datos derecha)
                RowLayout {
                    visible: ctrl.currentGreenhouse > 0
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.margins: 16
                    spacing: 16

                    // Izquierda: 6 cuadrículas (Celda 1 .. Celda 6)
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        Layout.preferredWidth: 1
                        radius: 14
                        color: ventana.colCard
                        border.color: ventana.colBorder

                        ColumnLayout {
                            anchors.fill: parent
                            anchors.margins: 14
                            spacing: 10

                            Label {
                                text: "Seleccione una celda — " + ctrl.greenhouseNames[ctrl.currentGreenhouse]
                                font.pixelSize: 15
                                font.bold: true
                                color: ventana.colText
                            }

                            GridLayout {
                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                columns: 2
                                rowSpacing: 12
                                columnSpacing: 12

                                Repeater {
                                    model: 6

                                    Rectangle {
                                        property bool inAlarm: ctrl.currentGreenhouse > 0 && ctrl.isCellInAlarm(index)
                                        property bool isSel: ctrl.selectedCell === index

                                        Layout.fillWidth: true
                                        Layout.fillHeight: true
                                        radius: 12
                                        color: isSel
                                               ? (inAlarm ? ventana.colRed : ventana.colGreen)
                                               : (inAlarm ? ventana.colRedLight : "#ECEFF1")
                                        border.color: inAlarm ? ventana.colRed : (isSel ? ventana.colGreenDark : "#B0BEC5")
                                        border.width: (isSel || inAlarm) ? 2 : 1

                                        Column {
                                            anchors.centerIn: parent
                                            spacing: 3

                                            Text {
                                                text: (inAlarm ? "⚠ " : "") + "Celda " + (index + 1)
                                                font.pixelSize: 18
                                                font.bold: true
                                                color: isSel ? "white" : (inAlarm ? ventana.colRed : ventana.colText)
                                                anchors.horizontalCenter: parent.horizontalCenter
                                            }

                                            Text {
                                                visible: inAlarm
                                                text: "Alarma activa"
                                                font.pixelSize: 11
                                                font.bold: true
                                                color: isSel ? "#FFEB3B" : ventana.colRed
                                                anchors.horizontalCenter: parent.horizontalCenter
                                            }
                                        }

                                        MouseArea {
                                            anchors.fill: parent
                                            cursorShape: Qt.PointingHandCursor
                                            onClicked: ctrl.selectedCell = index
                                        }
                                    }
                                }
                            }
                        }
                    }

                    // Derecha: Datos específicos de la celda seleccionada
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        Layout.preferredWidth: 1
                        radius: 14
                        color: ventana.colCard
                        border.color: ventana.colBorder

                        ColumnLayout {
                            anchors.fill: parent
                            anchors.margins: 18
                            spacing: 12

                            Label {
                                text: ctrl.greenhouseNames[ctrl.currentGreenhouse] + " · " + ctrl.cellNombreTexto
                                font.pixelSize: 20
                                font.bold: true
                                color: ventana.colText
                            }

                            Rectangle {
                                visible: ctrl.selectedCellInAlarm
                                Layout.fillWidth: true
                                implicitHeight: 38
                                radius: 8
                                color: ventana.colRedLight
                                border.color: ventana.colRed

                                Label {
                                    anchors.centerIn: parent
                                    text: ctrl.selectedCellAlarmText
                                    color: ventana.colRed
                                    font.bold: true
                                    font.pixelSize: 12
                                }
                            }

                            // Tarjeta 1: Temperatura actual
                            Rectangle {
                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                radius: 12
                                color: "#FFEBEE"
                                border.color: "#EF9A9A"

                                RowLayout {
                                    anchors.fill: parent
                                    anchors.margins: 16
                                    Label {
                                        text: "Temperatura actual"
                                        font.pixelSize: 16
                                        font.bold: true
                                        color: "#8E0000"
                                    }
                                    Item { Layout.fillWidth: true }
                                    Label {
                                        text: ctrl.cellTemperaturaTexto
                                        font.pixelSize: 28
                                        font.bold: true
                                        color: ventana.colRed
                                    }
                                }
                            }

                            // Tarjeta 2: Humedad del suelo actual
                            Rectangle {
                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                radius: 12
                                color: "#ECEFF1"
                                border.color: "#B0BEC5"

                                RowLayout {
                                    anchors.fill: parent
                                    anchors.margins: 16
                                    Label {
                                        text: "Humedad del suelo actual"
                                        font.pixelSize: 16
                                        font.bold: true
                                        color: "#263238"
                                    }
                                    Item { Layout.fillWidth: true }
                                    Label {
                                        text: ctrl.cellHumedadSueloTexto
                                        font.pixelSize: 28
                                        font.bold: true
                                        color: "#1565C0"
                                    }
                                }
                            }

                            // Tarjeta 3: Humedad del ambiente
                            Rectangle {
                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                radius: 12
                                color: "#E8F5E9"
                                border.color: "#A5D6A7"

                                RowLayout {
                                    anchors.fill: parent
                                    anchors.margins: 16
                                    Label {
                                        text: "Humedad del ambiente"
                                        font.pixelSize: 16
                                        font.bold: true
                                        color: "#1B5E20"
                                    }
                                    Item { Layout.fillWidth: true }
                                    Label {
                                        text: ctrl.cellHumedadAmbienteTexto
                                        font.pixelSize: 28
                                        font.bold: true
                                        color: ventana.colGreen
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    // -------------------------------------------------------------------------
    // PANTALLA 6: DETALLE Y RESOLUCIÓN DE ALARMA
    // -------------------------------------------------------------------------
    Component {
        id: vistaDetalleAlarma
        Rectangle {
            id: alarmDetailRoot
            property int alarmIndex: 0
            readonly property var alarmData: ctrl.activeAlarms[alarmIndex]

            color: ventana.colBg

            ColumnLayout {
                anchors.fill: parent
                spacing: 0

                AppHeader {
                    showCombo: false
                    onBackClicked: stack.pop()
                    onAlarmSelected: function(idx) {
                        stack.replace(vistaDetalleAlarma, { alarmIndex: idx })
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.margins: 16
                    spacing: 12

                    Rectangle {
                        Layout.fillWidth: true
                        implicitHeight: 60
                        radius: 12
                        color: alarmDetailRoot.alarmData.bgColor
                        border.color: alarmDetailRoot.alarmData.priorityColor
                        border.width: 2

                        RowLayout {
                            anchors.fill: parent
                            anchors.margins: 12
                            spacing: 12

                            Rectangle {
                                Layout.preferredWidth: 100
                                Layout.preferredHeight: 32
                                radius: 8
                                color: alarmDetailRoot.alarmData.priorityColor

                                Label {
                                    anchors.centerIn: parent
                                    text: "⚠ " + alarmDetailRoot.alarmData.priority
                                    color: "white"
                                    font.bold: true
                                    font.pixelSize: 12
                                }
                            }

                            Label {
                                text: alarmDetailRoot.alarmData.title
                                font.pixelSize: 19
                                font.bold: true
                                color: alarmDetailRoot.alarmData.priorityColor
                                Layout.fillWidth: true
                            }
                        }
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        color: ventana.colCard
                        radius: 12
                        border.color: ventana.colBorder
                        implicitHeight: infoCol.implicitHeight + 24

                        ColumnLayout {
                            id: infoCol
                            anchors.fill: parent
                            anchors.margins: 12
                            spacing: 6

                            Label {
                                text: "<b>Dónde:</b> " + alarmDetailRoot.alarmData.where
                                font.pixelSize: 14
                                color: ventana.colText
                                wrapMode: Text.WordWrap
                                Layout.fillWidth: true
                            }
                            Label {
                                text: "<b>Causa:</b> " + alarmDetailRoot.alarmData.cause
                                font.pixelSize: 14
                                color: ventana.colText
                                wrapMode: Text.WordWrap
                                Layout.fillWidth: true
                            }
                            Label {
                                text: "<b>Consecuencia:</b> " + alarmDetailRoot.alarmData.consequence
                                font.pixelSize: 14
                                color: ventana.colRed
                                wrapMode: Text.WordWrap
                                Layout.fillWidth: true
                            }
                        }
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        color: ventana.colCard
                        radius: 12
                        border.color: ventana.colBorder

                        ColumnLayout {
                            anchors.fill: parent
                            anchors.margins: 14
                            spacing: 8

                            Label {
                                text: "Qué hacer para solucionarlo"
                                font.pixelSize: 16
                                font.bold: true
                                color: ventana.colGreenDark
                            }

                            Repeater {
                                model: alarmDetailRoot.alarmData.steps
                                Rectangle {
                                    Layout.fillWidth: true
                                    implicitHeight: stepLbl.implicitHeight + 16
                                    radius: 8
                                    color: "#F1F8E9"
                                    border.color: "#C5E1A5"

                                    Label {
                                        id: stepLbl
                                        anchors.fill: parent
                                        anchors.margins: 8
                                        text: modelData
                                        font.pixelSize: 14
                                        color: ventana.colText
                                        wrapMode: Text.WordWrap
                                    }
                                }
                            }

                            Item { Layout.fillHeight: true }
                        }
                    }

                    RowLayout {
                        Layout.alignment: Qt.AlignRight
                        spacing: 12

                        Button {
                            text: "Cerrar aviso"
                            Layout.preferredHeight: 42
                            onClicked: stack.pop()
                        }

                        Button {
                            id: btnIrSolucion
                            text: alarmDetailRoot.alarmData.actionLabel
                            Layout.preferredHeight: 42
                            background: Rectangle {
                                radius: 8
                                color: btnIrSolucion.pressed ? ventana.colGreenDark : ventana.colGreen
                            }
                            contentItem: Text {
                                text: btnIrSolucion.text
                                color: "white"
                                font.bold: true
                                font.pixelSize: 14
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                                leftPadding: 16
                                rightPadding: 16
                            }
                            onClicked: {
                                ctrl.currentGreenhouse = alarmDetailRoot.alarmData.greenhouseIndex
                                if (alarmDetailRoot.alarmData.targetScreen === "valvulas")
                                    stack.push(vistaBombasValvulas)
                                else
                                    stack.push(vistaAcciones)
                            }
                        }
                    }
                }
            }
        }
    }

    // -------------------------------------------------------------------------
    // PANTALLA 7: CONFIRMACIÓN DE ACCIÓN (RF3 - pantalla completa con consecuencias)
    // -------------------------------------------------------------------------
    Component {
        id: vistaConfirmacion
        Rectangle {
            id: confirmRoot
            property string tituloAccion: "¿Confirmar acción?"
            property var consecuencias: []
            property string textoConfirmar: "Sí, confirmar"
            property string actuatorKey: ""
            property bool isValveClose: false

            color: ventana.colBg

            ColumnLayout {
                anchors.fill: parent
                spacing: 0

                AppHeader {
                    showCombo: false
                    onBackClicked: stack.pop()
                    onAlarmSelected: function(idx) {
                        stack.push(vistaDetalleAlarma, { alarmIndex: idx })
                    }
                }

                Item {
                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    Rectangle {
                        anchors.centerIn: parent
                        width: Math.min(parent.width - 80, 720)
                        implicitHeight: confirmCol.implicitHeight + 48
                        radius: 16
                        color: ventana.colCard
                        border.color: ventana.colAmber
                        border.width: 2

                        ColumnLayout {
                            id: confirmCol
                            anchors.fill: parent
                            anchors.margins: 24
                            spacing: 16

                            Rectangle {
                                Layout.fillWidth: true
                                implicitHeight: 44
                                radius: 8
                                color: ventana.colAmberLight
                                border.color: ventana.colAmber

                                Label {
                                    anchors.centerIn: parent
                                    text: "⚠ CONFIRMAR ACCIÓN"
                                    color: ventana.colAmber
                                    font.bold: true
                                    font.pixelSize: 15
                                }
                            }

                            Label {
                                text: confirmRoot.tituloAccion
                                font.pixelSize: 22
                                font.bold: true
                                color: ventana.colText
                                wrapMode: Text.WordWrap
                                Layout.fillWidth: true
                            }

                            Label {
                                text: "Consecuencias:"
                                font.pixelSize: 15
                                font.bold: true
                                color: ventana.colMuted
                            }

                            ColumnLayout {
                                Layout.fillWidth: true
                                spacing: 8

                                Repeater {
                                    model: confirmRoot.consecuencias
                                    Label {
                                        text: "• " + modelData
                                        font.pixelSize: 15
                                        color: ventana.colText
                                        wrapMode: Text.WordWrap
                                        Layout.fillWidth: true
                                    }
                                }
                            }

                            RowLayout {
                                Layout.fillWidth: true
                                Layout.topMargin: 12
                                spacing: 16

                                Button {
                                    id: btnCancelarAccion
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 50
                                    text: "Cancelar"
                                    background: Rectangle {
                                        radius: 10
                                        color: btnCancelarAccion.pressed ? "#CFD8DC" : "#ECEFF1"
                                        border.color: "#B0BEC5"
                                    }
                                    contentItem: Text {
                                        text: btnCancelarAccion.text
                                        color: ventana.colText
                                        font.bold: true
                                        font.pixelSize: 16
                                        horizontalAlignment: Text.AlignHCenter
                                        verticalAlignment: Text.AlignVCenter
                                    }
                                    onClicked: stack.pop()
                                }

                                Button {
                                    id: btnConfirmarAccion
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 50
                                    text: confirmRoot.textoConfirmar
                                    background: Rectangle {
                                        radius: 10
                                        color: btnConfirmarAccion.pressed
                                               ? (confirmRoot.isValveClose ? "#8E0000" : ventana.colGreenDark)
                                               : (confirmRoot.isValveClose ? ventana.colRed : ventana.colGreen)
                                    }
                                    contentItem: Text {
                                        text: btnConfirmarAccion.text
                                        color: "white"
                                        font.bold: true
                                        font.pixelSize: 16
                                        horizontalAlignment: Text.AlignHCenter
                                        verticalAlignment: Text.AlignVCenter
                                    }
                                    onClicked: {
                                        if (confirmRoot.actuatorKey.length > 0)
                                            ctrl.toggleActuator(confirmRoot.actuatorKey)
                                        if (confirmRoot.isValveClose)
                                            ventana.valvulaS3Cerrada = true
                                        stack.pop()
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}