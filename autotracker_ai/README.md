# AutoTracker AI

App móvil (iOS + Android) en Flutter para registrar viajes automáticamente,
generar alertas de mantenimiento con IA (Vision) y monetizar con un modelo
freemium vía RevenueCat.

## Stack
- **Flutter** (Material 3)
- **Riverpod v2** — state management
- **go_router** — navegación declarativa
- **Firebase** — Auth (y Firestore/Storage/Functions por feature)
- UI en **español**, código en **inglés**

## Arquitectura
Clean Architecture *feature-first*: cada feature tiene sus capas
`data / domain / presentation`. Ver árbol de carpetas en `lib/`.

## Puesta en marcha
```bash
cd autotracker_ai
flutter pub get

# Conecta tu proyecto de Firebase (genera firebase_options.dart real):
dart pub global activate flutterfire_cli
flutterfire configure

flutter run
```

> El archivo `lib/core/config/firebase_options.dart` incluido es una
> **plantilla** con placeholders. `flutterfire configure` lo sobrescribe con
> tus credenciales reales.

## Estado del proyecto
Construcción **pantalla por pantalla**.

- [x] **Onboarding / Auth** — carrusel de bienvenida, login, registro,
      Google Sign-In, gestión de sesión y redirección.
- [ ] Dashboard (Home)
- [ ] Tracking de viajes (background)
- [ ] Escaneo de manuales con IA (Vision)
- [ ] Paywall / Suscripciones (RevenueCat)
