/****************************************************************************
** Meta object code from reading C++ file 'invernaderocontroller.h'
**
** Created by: The Qt Meta Object Compiler version 69 (Qt 6.11.2)
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include "../../../invernaderocontroller.h"
#include <QtCore/qmetatype.h>

#include <QtCore/qtmochelpers.h>

#include <memory>


#include <QtCore/qxptype_traits.h>
#if !defined(Q_MOC_OUTPUT_REVISION)
#error "The header file 'invernaderocontroller.h' doesn't include <QObject>."
#elif Q_MOC_OUTPUT_REVISION != 69
#error "This file was generated using the moc from 6.11.2. It"
#error "cannot be used with the include files from this version of Qt."
#error "(The moc has changed too much.)"
#endif

#ifndef Q_CONSTINIT
#define Q_CONSTINIT
#endif

QT_WARNING_PUSH
QT_WARNING_DISABLE_DEPRECATED
QT_WARNING_DISABLE_GCC("-Wuseless-cast")
namespace {
struct qt_meta_tag_ZN21InvernaderoControllerE_t {};
} // unnamed namespace

template <> constexpr inline auto InvernaderoController::qt_create_metaobjectdata<qt_meta_tag_ZN21InvernaderoControllerE_t>()
{
    namespace QMC = QtMocConstants;
    QtMocHelpers::StringRefStorage qt_stringData {
        "InvernaderoController",
        "currentGreenhouseChanged",
        "",
        "activeAlarmsChanged",
        "selectedCellChanged",
        "actuatorsChanged",
        "configChanged",
        "setActuatorMode",
        "actuator",
        "isAuto",
        "toggleActuator",
        "validarHora",
        "hora",
        "saveAutoConfig",
        "vent",
        "malla",
        "cal",
        "riego",
        "hIni",
        "hFin",
        "getChartSeries",
        "QVariantList",
        "parametro",
        "getValvesForCurrentGreenhouse",
        "isCellInAlarm",
        "cellIndex",
        "currentGreenhouse",
        "greenhouseNames",
        "activeAlarms",
        "currentValves",
        "selectedCell",
        "cellNombreTexto",
        "cellTemperaturaTexto",
        "cellHumedadSueloTexto",
        "cellHumedadAmbienteTexto",
        "selectedCellInAlarm",
        "selectedCellAlarmText",
        "ventanasAuto",
        "ventanasOn",
        "mallaAuto",
        "mallaOn",
        "calefaccionAuto",
        "calefaccionOn",
        "riegoAuto",
        "riegoOn",
        "umbralVentanas",
        "umbralMalla",
        "umbralCalefaccion",
        "umbralRiego",
        "horaInicioRiego",
        "horaFinRiego"
    };

    QtMocHelpers::UintData qt_methods {
        // Signal 'currentGreenhouseChanged'
        QtMocHelpers::SignalData<void()>(1, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'activeAlarmsChanged'
        QtMocHelpers::SignalData<void()>(3, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'selectedCellChanged'
        QtMocHelpers::SignalData<void()>(4, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'actuatorsChanged'
        QtMocHelpers::SignalData<void()>(5, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'configChanged'
        QtMocHelpers::SignalData<void()>(6, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'setActuatorMode'
        QtMocHelpers::MethodData<void(const QString &, bool)>(7, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 8 }, { QMetaType::Bool, 9 },
        }}),
        // Method 'toggleActuator'
        QtMocHelpers::MethodData<void(const QString &)>(10, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 8 },
        }}),
        // Method 'validarHora'
        QtMocHelpers::MethodData<bool(const QString &) const>(11, 2, QMC::AccessPublic, QMetaType::Bool, {{
            { QMetaType::QString, 12 },
        }}),
        // Method 'saveAutoConfig'
        QtMocHelpers::MethodData<bool(int, int, int, int, const QString &, const QString &)>(13, 2, QMC::AccessPublic, QMetaType::Bool, {{
            { QMetaType::Int, 14 }, { QMetaType::Int, 15 }, { QMetaType::Int, 16 }, { QMetaType::Int, 17 },
            { QMetaType::QString, 18 }, { QMetaType::QString, 19 },
        }}),
        // Method 'getChartSeries'
        QtMocHelpers::MethodData<QVariantList(const QString &) const>(20, 2, QMC::AccessPublic, 0x80000000 | 21, {{
            { QMetaType::QString, 22 },
        }}),
        // Method 'getValvesForCurrentGreenhouse'
        QtMocHelpers::MethodData<QVariantList() const>(23, 2, QMC::AccessPublic, 0x80000000 | 21),
        // Method 'isCellInAlarm'
        QtMocHelpers::MethodData<bool(int) const>(24, 2, QMC::AccessPublic, QMetaType::Bool, {{
            { QMetaType::Int, 25 },
        }}),
    };
    QtMocHelpers::UintData qt_properties {
        // property 'currentGreenhouse'
        QtMocHelpers::PropertyData<int>(26, QMetaType::Int, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 0),
        // property 'greenhouseNames'
        QtMocHelpers::PropertyData<QStringList>(27, QMetaType::QStringList, QMC::DefaultPropertyFlags | QMC::Constant),
        // property 'activeAlarms'
        QtMocHelpers::PropertyData<QVariantList>(28, 0x80000000 | 21, QMC::DefaultPropertyFlags | QMC::EnumOrFlag, 1),
        // property 'currentValves'
        QtMocHelpers::PropertyData<QVariantList>(29, 0x80000000 | 21, QMC::DefaultPropertyFlags | QMC::EnumOrFlag, 0),
        // property 'selectedCell'
        QtMocHelpers::PropertyData<int>(30, QMetaType::Int, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 2),
        // property 'cellNombreTexto'
        QtMocHelpers::PropertyData<QString>(31, QMetaType::QString, QMC::DefaultPropertyFlags, 2),
        // property 'cellTemperaturaTexto'
        QtMocHelpers::PropertyData<QString>(32, QMetaType::QString, QMC::DefaultPropertyFlags, 2),
        // property 'cellHumedadSueloTexto'
        QtMocHelpers::PropertyData<QString>(33, QMetaType::QString, QMC::DefaultPropertyFlags, 2),
        // property 'cellHumedadAmbienteTexto'
        QtMocHelpers::PropertyData<QString>(34, QMetaType::QString, QMC::DefaultPropertyFlags, 2),
        // property 'selectedCellInAlarm'
        QtMocHelpers::PropertyData<bool>(35, QMetaType::Bool, QMC::DefaultPropertyFlags, 2),
        // property 'selectedCellAlarmText'
        QtMocHelpers::PropertyData<QString>(36, QMetaType::QString, QMC::DefaultPropertyFlags, 2),
        // property 'ventanasAuto'
        QtMocHelpers::PropertyData<bool>(37, QMetaType::Bool, QMC::DefaultPropertyFlags, 3),
        // property 'ventanasOn'
        QtMocHelpers::PropertyData<bool>(38, QMetaType::Bool, QMC::DefaultPropertyFlags, 3),
        // property 'mallaAuto'
        QtMocHelpers::PropertyData<bool>(39, QMetaType::Bool, QMC::DefaultPropertyFlags, 3),
        // property 'mallaOn'
        QtMocHelpers::PropertyData<bool>(40, QMetaType::Bool, QMC::DefaultPropertyFlags, 3),
        // property 'calefaccionAuto'
        QtMocHelpers::PropertyData<bool>(41, QMetaType::Bool, QMC::DefaultPropertyFlags, 3),
        // property 'calefaccionOn'
        QtMocHelpers::PropertyData<bool>(42, QMetaType::Bool, QMC::DefaultPropertyFlags, 3),
        // property 'riegoAuto'
        QtMocHelpers::PropertyData<bool>(43, QMetaType::Bool, QMC::DefaultPropertyFlags, 3),
        // property 'riegoOn'
        QtMocHelpers::PropertyData<bool>(44, QMetaType::Bool, QMC::DefaultPropertyFlags, 3),
        // property 'umbralVentanas'
        QtMocHelpers::PropertyData<int>(45, QMetaType::Int, QMC::DefaultPropertyFlags, 4),
        // property 'umbralMalla'
        QtMocHelpers::PropertyData<int>(46, QMetaType::Int, QMC::DefaultPropertyFlags, 4),
        // property 'umbralCalefaccion'
        QtMocHelpers::PropertyData<int>(47, QMetaType::Int, QMC::DefaultPropertyFlags, 4),
        // property 'umbralRiego'
        QtMocHelpers::PropertyData<int>(48, QMetaType::Int, QMC::DefaultPropertyFlags, 4),
        // property 'horaInicioRiego'
        QtMocHelpers::PropertyData<QString>(49, QMetaType::QString, QMC::DefaultPropertyFlags, 4),
        // property 'horaFinRiego'
        QtMocHelpers::PropertyData<QString>(50, QMetaType::QString, QMC::DefaultPropertyFlags, 4),
    };
    QtMocHelpers::UintData qt_enums {
    };
    return QtMocHelpers::metaObjectData<InvernaderoController, qt_meta_tag_ZN21InvernaderoControllerE_t>(QMC::MetaObjectFlag{}, qt_stringData,
            qt_methods, qt_properties, qt_enums);
}
Q_CONSTINIT const QMetaObject InvernaderoController::staticMetaObject = { {
    QMetaObject::SuperData::link<QObject::staticMetaObject>(),
    qt_staticMetaObjectStaticContent<qt_meta_tag_ZN21InvernaderoControllerE_t>.stringdata,
    qt_staticMetaObjectStaticContent<qt_meta_tag_ZN21InvernaderoControllerE_t>.data,
    qt_static_metacall,
    nullptr,
    qt_staticMetaObjectRelocatingContent<qt_meta_tag_ZN21InvernaderoControllerE_t>.metaTypes,
    nullptr
} };

void InvernaderoController::qt_static_metacall(QObject *_o, QMetaObject::Call _c, int _id, void **_a)
{
    auto *_t = static_cast<InvernaderoController *>(_o);
    if (_c == QMetaObject::InvokeMetaMethod) {
        switch (_id) {
        case 0: _t->currentGreenhouseChanged(); break;
        case 1: _t->activeAlarmsChanged(); break;
        case 2: _t->selectedCellChanged(); break;
        case 3: _t->actuatorsChanged(); break;
        case 4: _t->configChanged(); break;
        case 5: _t->setActuatorMode((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<bool>>(_a[2]))); break;
        case 6: _t->toggleActuator((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1]))); break;
        case 7: { bool _r = _t->validarHora((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])));
            if (_a[0]) *reinterpret_cast<bool*>(_a[0]) = std::move(_r); }  break;
        case 8: { bool _r = _t->saveAutoConfig((*reinterpret_cast<std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<int>>(_a[2])),(*reinterpret_cast<std::add_pointer_t<int>>(_a[3])),(*reinterpret_cast<std::add_pointer_t<int>>(_a[4])),(*reinterpret_cast<std::add_pointer_t<QString>>(_a[5])),(*reinterpret_cast<std::add_pointer_t<QString>>(_a[6])));
            if (_a[0]) *reinterpret_cast<bool*>(_a[0]) = std::move(_r); }  break;
        case 9: { QVariantList _r = _t->getChartSeries((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])));
            if (_a[0]) *reinterpret_cast<QVariantList*>(_a[0]) = std::move(_r); }  break;
        case 10: { QVariantList _r = _t->getValvesForCurrentGreenhouse();
            if (_a[0]) *reinterpret_cast<QVariantList*>(_a[0]) = std::move(_r); }  break;
        case 11: { bool _r = _t->isCellInAlarm((*reinterpret_cast<std::add_pointer_t<int>>(_a[1])));
            if (_a[0]) *reinterpret_cast<bool*>(_a[0]) = std::move(_r); }  break;
        default: ;
        }
    }
    if (_c == QMetaObject::IndexOfMethod) {
        if (QtMocHelpers::indexOfMethod<void (InvernaderoController::*)()>(_a, &InvernaderoController::currentGreenhouseChanged, 0))
            return;
        if (QtMocHelpers::indexOfMethod<void (InvernaderoController::*)()>(_a, &InvernaderoController::activeAlarmsChanged, 1))
            return;
        if (QtMocHelpers::indexOfMethod<void (InvernaderoController::*)()>(_a, &InvernaderoController::selectedCellChanged, 2))
            return;
        if (QtMocHelpers::indexOfMethod<void (InvernaderoController::*)()>(_a, &InvernaderoController::actuatorsChanged, 3))
            return;
        if (QtMocHelpers::indexOfMethod<void (InvernaderoController::*)()>(_a, &InvernaderoController::configChanged, 4))
            return;
    }
    if (_c == QMetaObject::ReadProperty) {
        void *_v = _a[0];
        switch (_id) {
        case 0: *reinterpret_cast<int*>(_v) = _t->currentGreenhouse(); break;
        case 1: *reinterpret_cast<QStringList*>(_v) = _t->greenhouseNames(); break;
        case 2: *reinterpret_cast<QVariantList*>(_v) = _t->activeAlarms(); break;
        case 3: *reinterpret_cast<QVariantList*>(_v) = _t->getValvesForCurrentGreenhouse(); break;
        case 4: *reinterpret_cast<int*>(_v) = _t->selectedCell(); break;
        case 5: *reinterpret_cast<QString*>(_v) = _t->cellNombreTexto(); break;
        case 6: *reinterpret_cast<QString*>(_v) = _t->cellTemperaturaTexto(); break;
        case 7: *reinterpret_cast<QString*>(_v) = _t->cellHumedadSueloTexto(); break;
        case 8: *reinterpret_cast<QString*>(_v) = _t->cellHumedadAmbienteTexto(); break;
        case 9: *reinterpret_cast<bool*>(_v) = _t->selectedCellInAlarm(); break;
        case 10: *reinterpret_cast<QString*>(_v) = _t->selectedCellAlarmText(); break;
        case 11: *reinterpret_cast<bool*>(_v) = _t->ventanasAuto(); break;
        case 12: *reinterpret_cast<bool*>(_v) = _t->ventanasOn(); break;
        case 13: *reinterpret_cast<bool*>(_v) = _t->mallaAuto(); break;
        case 14: *reinterpret_cast<bool*>(_v) = _t->mallaOn(); break;
        case 15: *reinterpret_cast<bool*>(_v) = _t->calefaccionAuto(); break;
        case 16: *reinterpret_cast<bool*>(_v) = _t->calefaccionOn(); break;
        case 17: *reinterpret_cast<bool*>(_v) = _t->riegoAuto(); break;
        case 18: *reinterpret_cast<bool*>(_v) = _t->riegoOn(); break;
        case 19: *reinterpret_cast<int*>(_v) = _t->umbralVentanas(); break;
        case 20: *reinterpret_cast<int*>(_v) = _t->umbralMalla(); break;
        case 21: *reinterpret_cast<int*>(_v) = _t->umbralCalefaccion(); break;
        case 22: *reinterpret_cast<int*>(_v) = _t->umbralRiego(); break;
        case 23: *reinterpret_cast<QString*>(_v) = _t->horaInicioRiego(); break;
        case 24: *reinterpret_cast<QString*>(_v) = _t->horaFinRiego(); break;
        default: break;
        }
    }
    if (_c == QMetaObject::WriteProperty) {
        void *_v = _a[0];
        switch (_id) {
        case 0: _t->setCurrentGreenhouse(*reinterpret_cast<int*>(_v)); break;
        case 4: _t->setSelectedCell(*reinterpret_cast<int*>(_v)); break;
        default: break;
        }
    }
}

const QMetaObject *InvernaderoController::metaObject() const
{
    return QObject::d_ptr->metaObject ? QObject::d_ptr->dynamicMetaObject() : &staticMetaObject;
}

void *InvernaderoController::qt_metacast(const char *_clname)
{
    if (!_clname) return nullptr;
    if (!strcmp(_clname, qt_staticMetaObjectStaticContent<qt_meta_tag_ZN21InvernaderoControllerE_t>.strings))
        return static_cast<void*>(this);
    return QObject::qt_metacast(_clname);
}

int InvernaderoController::qt_metacall(QMetaObject::Call _c, int _id, void **_a)
{
    _id = QObject::qt_metacall(_c, _id, _a);
    if (_id < 0)
        return _id;
    if (_c == QMetaObject::InvokeMetaMethod) {
        if (_id < 12)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 12;
    }
    if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        if (_id < 12)
            *reinterpret_cast<QMetaType *>(_a[0]) = QMetaType();
        _id -= 12;
    }
    if (_c == QMetaObject::ReadProperty || _c == QMetaObject::WriteProperty
            || _c == QMetaObject::ResetProperty || _c == QMetaObject::BindableProperty
            || _c == QMetaObject::RegisterPropertyMetaType) {
        qt_static_metacall(this, _c, _id, _a);
        _id -= 25;
    }
    return _id;
}

// SIGNAL 0
void InvernaderoController::currentGreenhouseChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 0, nullptr);
}

// SIGNAL 1
void InvernaderoController::activeAlarmsChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 1, nullptr);
}

// SIGNAL 2
void InvernaderoController::selectedCellChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 2, nullptr);
}

// SIGNAL 3
void InvernaderoController::actuatorsChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 3, nullptr);
}

// SIGNAL 4
void InvernaderoController::configChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 4, nullptr);
}
QT_WARNING_POP
