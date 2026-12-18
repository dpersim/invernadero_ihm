#include "invernaderocontroller.h"
#include <QRegularExpression>

InvernaderoController::InvernaderoController(QObject *parent)
    : QObject(parent)
{
    // Símbolo de alarma en los invernaderos afectados (Inv. 2 y Inv. 3)
    m_greenhouseNames << "Vista general"
                      << "Invernadero 1 (Tomate)"
                      << "⚠ Invernadero 2 (Pimiento)"
                      << "⚠ Invernadero 3 (Tomate)";

    // Alarmas activas con causa, consecuencia y pasos de resolución de la memoria
    QVariantMap alarmaTemp;
    alarmaTemp["summary"]         = "Crítica · Inv. 2: Temperatura muy alta (38,4 °C)";
    alarmaTemp["priority"]        = "CRÍTICA";
    alarmaTemp["priorityColor"]   = "#C62828";
    alarmaTemp["bgColor"]         = "#FFEBEE";
    alarmaTemp["title"]           = "Temperatura muy alta";
    alarmaTemp["where"]           = "Invernadero 2 (Pimiento) · Celda 4 (desde las 07:31)";
    alarmaTemp["cause"]           = "38,4 °C (máximo configurado: 30 °C) con las ventanas cenitales cerradas.";
    alarmaTemp["consequence"]     = "Estrés térmico severo y riesgo de pérdida de cosecha.";
    alarmaTemp["steps"]           = QStringList{
        "1. Abrir las ventanas cenitales del Invernadero 2.",
        "2. Extender la malla de sombreo para reducir la radiación solar.",
        "3. Comprobar en 10 minutos que la temperatura interior desciende hacia el umbral."
    };
    alarmaTemp["greenhouseIndex"] = 2;
    alarmaTemp["targetScreen"]    = "acciones";
    alarmaTemp["actionLabel"]     = "Ir a Acciones (Inv. 2)";

    QVariantMap alarmaValvula;
    alarmaValvula["summary"]         = "Alta · Inv. 3 (Sector 3): Válvula V3 atascada (suelo 91%)";
    alarmaValvula["priority"]        = "ALTA";
    alarmaValvula["priorityColor"]   = "#EF6C00";
    alarmaValvula["bgColor"]         = "#FFF3E0";
    alarmaValvula["title"]           = "Fallo en aspersores / Válvula Sector 3 atascada";
    alarmaValvula["where"]           = "Invernadero 3 (Tomate) · Sector 3 / Celda 3 (desde las 07:05)";
    alarmaValvula["cause"]           = "La electroválvula V3 no responde y los aspersores siguen regando (humedad del suelo al 91%).";
    alarmaValvula["consequence"]     = "Riesgo de inundación en la parcela y ahogamiento de las plantas.";
    alarmaValvula["steps"]           = QStringList{
        "1. Realizar un corte preventivo cerrando la electroválvula del Sector 3.",
        "2. Verificar en el esquema hidráulico que el flujo de agua se ha detenido.",
        "3. Revisar y reparar manualmente los aspersores del sector dañado antes de restablecer el funcionamiento normal."
    };
    alarmaValvula["greenhouseIndex"] = 3;
    alarmaValvula["targetScreen"]    = "valvulas";
    alarmaValvula["actionLabel"]     = "Ir a Bombas y Válvulas (Inv. 3)";

    m_activeAlarms << alarmaTemp << alarmaValvula;

    // Datos simulados coherentes con la app de escritorio (6 celdas por invernadero)
    const double baseTemp[3] = { 24.1, 36.2, 25.0 };
    const double baseSoil[3] = { 42.0, 35.0, 39.0 };
    const double baseAir[3]  = { 65.0, 48.0, 68.0 };

    for (int gh = 0; gh < 3; ++gh) {
        for (int c = 0; c < 6; ++c) {
            m_cells[gh][c].temperatura     = baseTemp[gh] + (c % 3) * 0.6 - (c / 3) * 0.4;
            m_cells[gh][c].humedadSuelo    = baseSoil[gh] + (c % 2) * 1.5 - (c / 2) * 0.8;
            m_cells[gh][c].humedadAmbiente = baseAir[gh]  - (c % 2) * 1.0 + (c / 3) * 0.8;
            m_cells[gh][c].hasAlarm        = false;
        }
    }

    // Celda 4 (índice 3) de Invernadero 2 (índice 1) con alarma crítica de temperatura
    m_cells[1][3].temperatura = 38.4;
    m_cells[1][3].hasAlarm    = true;
    m_cells[1][3].alarmText   = "⚠ Alarma crítica: Temperatura 38,4 °C (máx. 30 °C)";

    // Celda 3 (índice 2) de Invernadero 3 (índice 2) con alarma alta de riego/válvula
    m_cells[2][2].humedadSuelo = 91.0;
    m_cells[2][2].hasAlarm     = true;
    m_cells[2][2].alarmText    = "⚠ Alarma alta: Válvula Sector 3 atascada (suelo 91%)";

    // En Inv. 3 las ventanas están abiertas inicialmente como en el panel de escritorio
    m_actuators[3].ventanasOn = true;
}

void InvernaderoController::setCurrentGreenhouse(int index)
{
    if (index < 0 || index >= m_greenhouseNames.size() || index == m_currentGreenhouse)
        return;

    m_currentGreenhouse = index;
    m_selectedCell = 0;
    emit currentGreenhouseChanged();
    emit selectedCellChanged();
    emit actuatorsChanged();
}

void InvernaderoController::setSelectedCell(int index)
{
    if (index < 0 || index >= 6 || index == m_selectedCell)
        return;

    m_selectedCell = index;
    emit selectedCellChanged();
}

QString InvernaderoController::cellNombreTexto() const
{
    return QString("Celda %1").arg(m_selectedCell + 1);
}

QString InvernaderoController::cellTemperaturaTexto() const
{
    if (m_currentGreenhouse <= 0)
        return "-- °C";
    double val = m_cells[m_currentGreenhouse - 1][m_selectedCell].temperatura;
    return QString::number(val, 'f', 1) + " °C";
}

QString InvernaderoController::cellHumedadSueloTexto() const
{
    if (m_currentGreenhouse <= 0)
        return "-- %";
    double val = m_cells[m_currentGreenhouse - 1][m_selectedCell].humedadSuelo;
    return QString::number(val, 'f', 1) + " %";
}

QString InvernaderoController::cellHumedadAmbienteTexto() const
{
    if (m_currentGreenhouse <= 0)
        return "-- %";
    double val = m_cells[m_currentGreenhouse - 1][m_selectedCell].humedadAmbiente;
    return QString::number(val, 'f', 1) + " %";
}

bool InvernaderoController::selectedCellInAlarm() const
{
    return isCellInAlarm(m_selectedCell);
}

QString InvernaderoController::selectedCellAlarmText() const
{
    if (m_currentGreenhouse <= 0 || m_selectedCell < 0 || m_selectedCell >= 6)
        return {};
    return m_cells[m_currentGreenhouse - 1][m_selectedCell].alarmText;
}

bool InvernaderoController::isCellInAlarm(int cellIndex) const
{
    if (m_currentGreenhouse <= 0 || cellIndex < 0 || cellIndex >= 6)
        return false;
    return m_cells[m_currentGreenhouse - 1][cellIndex].hasAlarm;
}

void InvernaderoController::setActuatorMode(const QString &actuator, bool isAuto)
{
    ActuatorState &st = m_actuators[m_currentGreenhouse];
    if (actuator == "ventanas")          st.ventanasAuto = isAuto;
    else if (actuator == "malla")        st.mallaAuto = isAuto;
    else if (actuator == "calefaccion")  st.calefaccionAuto = isAuto;
    else if (actuator == "riego")        st.riegoAuto = isAuto;
    else return;

    emit actuatorsChanged();
}

void InvernaderoController::toggleActuator(const QString &actuator)
{
    ActuatorState &st = m_actuators[m_currentGreenhouse];
    if (actuator == "ventanas" && !st.ventanasAuto)            st.ventanasOn = !st.ventanasOn;
    else if (actuator == "malla" && !st.mallaAuto)             st.mallaOn = !st.mallaOn;
    else if (actuator == "calefaccion" && !st.calefaccionAuto) st.calefaccionOn = !st.calefaccionOn;
    else if (actuator == "riego" && !st.riegoAuto)             st.riegoOn = !st.riegoOn;
    else return;

    emit actuatorsChanged();
}

bool InvernaderoController::validarHora(const QString &hora) const
{
    static const QRegularExpression re("^([01]\\d|2[0-3]):[0-5]\\d$");
    return re.match(hora.trimmed()).hasMatch();
}

bool InvernaderoController::saveAutoConfig(int vent, int malla, int cal, int riego,
                                           const QString &hIni, const QString &hFin)
{
    if (!validarHora(hIni) || !validarHora(hFin))
        return false;

    m_umbralVentanas = vent;
    m_umbralMalla = malla;
    m_umbralCalefaccion = cal;
    m_umbralRiego = riego;
    m_horaInicioRiego = hIni.trimmed();
    m_horaFinRiego = hFin.trimmed();

    emit configChanged();
    return true;
}

QVariantList InvernaderoController::getChartSeries(const QString &parametro) const
{
    QVariantList result;

    if (parametro == "hum_soil") {
        result << QVariant(QVariantList{43, 42, 42, 41, 42, 42, 42, 42});
        result << QVariant(QVariantList{37, 36, 36, 35, 35, 35, 35, 35});
        result << QVariant(QVariantList{42, 46, 55, 68, 79, 86, 90, 91});
    } else if (parametro == "temp") {
        result << QVariant(QVariantList{21, 20, 20, 21, 22, 23, 24, 24});
        result << QVariant(QVariantList{22, 23, 25, 28, 32, 35, 37, 38});
        result << QVariant(QVariantList{20, 20, 21, 22, 23, 24, 25, 25});
    } else if (parametro == "hum_air") {
        result << QVariant(QVariantList{68, 67, 67, 66, 66, 65, 65, 65});
        result << QVariant(QVariantList{62, 60, 57, 55, 52, 50, 49, 48});
        result << QVariant(QVariantList{69, 69, 68, 68, 68, 68, 68, 68});
    } else if (parametro == "radiacion") {
        result << QVariant(QVariantList{0, 0, 50, 240, 520, 740, 860, 890});
        result << QVariant(QVariantList{0, 0, 45, 230, 510, 730, 855, 890});
        result << QVariant(QVariantList{0, 0, 40, 220, 500, 720, 845, 890});
    }

    return result;
}

QVariantList InvernaderoController::getValvesForCurrentGreenhouse() const
{
    QVariantList valves;
    const bool tieneAlarmaV3 = (m_currentGreenhouse == 0 || m_currentGreenhouse == 3);

    auto makeValve = [](const QString &name, const QString &state, const QString &color, bool hasAlarm) {
        QVariantMap m;
        m["name"]     = name;
        m["state"]    = state;
        m["color"]    = color;
        m["hasAlarm"] = hasAlarm;
        return m;
    };

    valves << makeValve("V1 · Sector 1", "Abierta\nSuelo: 42%", "#2E7D32", false)
           << makeValve("V2 · Sector 2", "Cerrada\nSuelo: 38%", "#546E7A", false)
           << makeValve(tieneAlarmaV3 ? "⚠ V3 · Sector 3" : "V3 · Sector 3",
                        tieneAlarmaV3 ? "ALARMA: Atascada\nSuelo: 91%" : "Cerrada\nSuelo: 37%",
                        tieneAlarmaV3 ? "#C62828" : "#546E7A",
                        tieneAlarmaV3)
           << makeValve("V4 · Sector 4", "Cerrada\nSuelo: 36%", "#546E7A", false);

    return valves;
}
