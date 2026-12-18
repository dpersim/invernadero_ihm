#ifndef INVERNADEROCONTROLLER_H
#define INVERNADEROCONTROLLER_H

#include <QObject>
#include <QStringList>
#include <QVariantList>
#include <QVariantMap>

class InvernaderoController : public QObject
{
    Q_OBJECT

    // Selección de invernadero y alarmas comunes
    Q_PROPERTY(int currentGreenhouse READ currentGreenhouse WRITE setCurrentGreenhouse NOTIFY currentGreenhouseChanged)
    Q_PROPERTY(QStringList greenhouseNames READ greenhouseNames CONSTANT)
    Q_PROPERTY(QVariantList activeAlarms READ activeAlarms NOTIFY activeAlarmsChanged)
    Q_PROPERTY(QVariantList currentValves READ getValvesForCurrentGreenhouse NOTIFY currentGreenhouseChanged)

    // Celda seleccionada en "Ver Datos" (0..5 -> Celda 1..6)
    Q_PROPERTY(int selectedCell READ selectedCell WRITE setSelectedCell NOTIFY selectedCellChanged)
    Q_PROPERTY(QString cellNombreTexto READ cellNombreTexto NOTIFY selectedCellChanged)
    Q_PROPERTY(QString cellTemperaturaTexto READ cellTemperaturaTexto NOTIFY selectedCellChanged)
    Q_PROPERTY(QString cellHumedadSueloTexto READ cellHumedadSueloTexto NOTIFY selectedCellChanged)
    Q_PROPERTY(QString cellHumedadAmbienteTexto READ cellHumedadAmbienteTexto NOTIFY selectedCellChanged)
    Q_PROPERTY(bool selectedCellInAlarm READ selectedCellInAlarm NOTIFY selectedCellChanged)
    Q_PROPERTY(QString selectedCellAlarmText READ selectedCellAlarmText NOTIFY selectedCellChanged)

    // 4 grupos de actuadores (Auto/Manual y estado activo)
    Q_PROPERTY(bool ventanasAuto READ ventanasAuto NOTIFY actuatorsChanged)
    Q_PROPERTY(bool ventanasOn READ ventanasOn NOTIFY actuatorsChanged)
    Q_PROPERTY(bool mallaAuto READ mallaAuto NOTIFY actuatorsChanged)
    Q_PROPERTY(bool mallaOn READ mallaOn NOTIFY actuatorsChanged)
    Q_PROPERTY(bool calefaccionAuto READ calefaccionAuto NOTIFY actuatorsChanged)
    Q_PROPERTY(bool calefaccionOn READ calefaccionOn NOTIFY actuatorsChanged)
    Q_PROPERTY(bool riegoAuto READ riegoAuto NOTIFY actuatorsChanged)
    Q_PROPERTY(bool riegoOn READ riegoOn NOTIFY actuatorsChanged)

    // Configuración del modo automático (Diapositiva 7)
    Q_PROPERTY(int umbralVentanas READ umbralVentanas NOTIFY configChanged)
    Q_PROPERTY(int umbralMalla READ umbralMalla NOTIFY configChanged)
    Q_PROPERTY(int umbralCalefaccion READ umbralCalefaccion NOTIFY configChanged)
    Q_PROPERTY(int umbralRiego READ umbralRiego NOTIFY configChanged)
    Q_PROPERTY(QString horaInicioRiego READ horaInicioRiego NOTIFY configChanged)
    Q_PROPERTY(QString horaFinRiego READ horaFinRiego NOTIFY configChanged)

public:
    explicit InvernaderoController(QObject *parent = nullptr);

    int currentGreenhouse() const { return m_currentGreenhouse; }
    void setCurrentGreenhouse(int index);

    QStringList greenhouseNames() const { return m_greenhouseNames; }
    QVariantList activeAlarms() const { return m_activeAlarms; }

    int selectedCell() const { return m_selectedCell; }
    void setSelectedCell(int index);
    QString cellNombreTexto() const;
    QString cellTemperaturaTexto() const;
    QString cellHumedadSueloTexto() const;
    QString cellHumedadAmbienteTexto() const;
    bool selectedCellInAlarm() const;
    QString selectedCellAlarmText() const;

    bool ventanasAuto() const { return m_actuators[m_currentGreenhouse].ventanasAuto; }
    bool ventanasOn() const { return m_actuators[m_currentGreenhouse].ventanasOn; }
    bool mallaAuto() const { return m_actuators[m_currentGreenhouse].mallaAuto; }
    bool mallaOn() const { return m_actuators[m_currentGreenhouse].mallaOn; }
    bool calefaccionAuto() const { return m_actuators[m_currentGreenhouse].calefaccionAuto; }
    bool calefaccionOn() const { return m_actuators[m_currentGreenhouse].calefaccionOn; }
    bool riegoAuto() const { return m_actuators[m_currentGreenhouse].riegoAuto; }
    bool riegoOn() const { return m_actuators[m_currentGreenhouse].riegoOn; }

    int umbralVentanas() const { return m_umbralVentanas; }
    int umbralMalla() const { return m_umbralMalla; }
    int umbralCalefaccion() const { return m_umbralCalefaccion; }
    int umbralRiego() const { return m_umbralRiego; }
    QString horaInicioRiego() const { return m_horaInicioRiego; }
    QString horaFinRiego() const { return m_horaFinRiego; }

    // Funciones invocables desde QML
    Q_INVOKABLE void setActuatorMode(const QString &actuator, bool isAuto);
    Q_INVOKABLE void toggleActuator(const QString &actuator);
    Q_INVOKABLE bool validarHora(const QString &hora) const;
    Q_INVOKABLE bool saveAutoConfig(int vent, int malla, int cal, int riego,
                                    const QString &hIni, const QString &hFin);
    Q_INVOKABLE QVariantList getChartSeries(const QString &parametro) const;
    Q_INVOKABLE QVariantList getValvesForCurrentGreenhouse() const;
    Q_INVOKABLE bool isCellInAlarm(int cellIndex) const;

signals:
    void currentGreenhouseChanged();
    void activeAlarmsChanged();
    void selectedCellChanged();
    void actuatorsChanged();
    void configChanged();

private:
    struct ActuatorState {
        bool ventanasAuto = true;
        bool ventanasOn = false;
        bool mallaAuto = true;
        bool mallaOn = false;
        bool calefaccionAuto = true;
        bool calefaccionOn = false;
        bool riegoAuto = true;
        bool riegoOn = false;
    };

    struct CellData {
        double temperatura = 0.0;
        double humedadSuelo = 0.0;
        double humedadAmbiente = 0.0;
        bool hasAlarm = false;
        QString alarmText;
    };

    int m_currentGreenhouse = 0; // 0 = Vista general, 1..3 = Invernaderos
    int m_selectedCell = 0;      // 0..5 = Celda 1..6

    QStringList m_greenhouseNames;
    QVariantList m_activeAlarms;
    ActuatorState m_actuators[4];
    CellData m_cells[3][6];      // 3 invernaderos x 6 celdas

    // Parámetros de configuración automática
    int m_umbralVentanas = 30;
    int m_umbralMalla = 800;
    int m_umbralCalefaccion = 15;
    int m_umbralRiego = 35;
    QString m_horaInicioRiego = "06:30";
    QString m_horaFinRiego = "07:00";
};

#endif // INVERNADEROCONTROLLER_H
