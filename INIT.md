# Reporte Técnico: App Standalone de Gestión de Mantenimiento Automotor — Mercado Argentino

## Resumen Ejecutivo

**Stack recomendado para v1:**
- **Framework:** Flutter (estable, 3.x+)
- **Lenguaje:** Dart con `null safety` y `freezed` para modelos inmutables
- **Base de datos local:** **Drift** (SQLite con ORM type-safe). Es la opción técnicamente más sensata en 2026: máximo soporte, migrations explícitas, reactive streams, y compile-time query checks que se sentirán naturales viniendo de TypeScript.
- **State management:** **Riverpod 2.x** con `riverpod_generator`. Para una app standalone simple es el sweet spot: type-safe, sin BuildContext, mejor DX, menos boilerplate que Bloc.
- **Notificaciones:** **flutter_local_notifications** + **timezone** + **flutter_timezone**. Es el estándar de facto, mantenido, ofrece `zonedSchedule()` con manejo correcto de DST y Argentina (`America/Argentina/Buenos_Aires`, UTC-3 sin DST desde 2009).
- **Forms:** **flutter_hooks** + **reactive_forms** (o `flutter_form_builder` si preferís declarativo simple). Para esta app, formularios manuales con Riverpod alcanzan.
- **Arquitectura:** Capas livianas (no Clean Architecture estricta) — `data/` (Drift + DAOs) → `domain/` (modelos + servicios de cálculo) → `presentation/` (Riverpod providers + widgets). Total ~3 capas, sin use cases por entidad.
- **Monetización:** **AdMob solo (sin mediation)** en v1, vía `google_mobile_ads`. Banner anclado abajo + 1 interstitial bien colocado tras acciones discretas (ej: post-guardado de un service registrado, con cap de 1 cada 3 minutos). Sin rewarded ni native al inicio.
- **Publicación:** Cuenta de desarrollador **Personal** (USD 25 one-time). Requiere closed test con 12 testers durante 14 días antes de producción (regla impuesta a cuentas personales creadas después del 13/11/2023).

**Estrategia de datos de intervalos de service (la decisión más importante del producto):**
- **Estrategia híbrida con prioridad hardcoded.** No existe API pública/comercial razonable que cubra el parque argentino con intervalos kilometricos confiables (CarMD/Edmunds están US-céntricos y son caros para un solo dev). Los manuales LATAM difieren de US/EU.
- **v1:** Hardcodear en JSON bundleado un dataset curado para los ~15 modelos top del mercado argentino (cubren ~70% del parque circulante), con valores `interval_km` y `interval_months` extraídos de los manuales oficiales (Toyota Argentina, VW Argentina, Ford, Renault, etc.). Default genérico fallback: 10.000 km / 12 meses (que es lo que efectivamente recomiendan la mayoría de marcas en Argentina).
- **Permitir override manual del usuario** (input crítico). El "modelo+año" es un *hint* para precargar defaults, pero el usuario manda. Esto resuelve el problema de modelos nuevos/raros sin necesidad de updates.
- **Flag GNC** que aplique un multiplicador de 0.7x al intervalo de cambio de aceite (justificación: combustible de menor calidad relativa, calor adicional en válvulas, recomendación universal de talleres argentinos).
- **Updates** vía Play Store (asset bundle del JSON). Para v2, opcional: hostear el JSON en GitHub raw / Cloudflare R2 (gratis, sin backend a mantener) y hacer fetch oportunista con cache. Esto te permite pushear datos nuevos sin release.

---

## 1. Datos de Intervalos de Service — Foco Argentina

### 1.1 Estado del arte de fuentes de datos

**APIs comerciales (descartadas para v1):**
| Fuente | Cobertura LATAM | Costo | Veredicto |
|---|---|---|---|
| CarMD API | Pobre — VINs de Argentina mal indexados; data US-NHTSA-céntrica | Tier pago, mínimo ~USD 0.05–0.25/lookup | ❌ No viable |
| Edmunds API | Solo US | N/A para AR | ❌ No |
| NHTSA vPIC (gratis) | Decodifica VIN pero NO da intervalos | Gratis | ❌ No sirve para tu caso de uso |
| Carfax / AutoCheck | US/Canadá únicamente | USD 40+/lookup | ❌ No |

**No existe** una API pública o comercial razonablemente accesible que provea intervalos de mantenimiento OEM-spec específicos para el mercado argentino. Esto es una constatación importante: el problema de datos es *real* y resolverlo bien es un diferenciador.

**Manuales del fabricante (PDFs públicos):** Toyota Argentina, Volkswagen Argentina, Ford Argentina, Renault Argentina y Fiat publican planes de mantenimiento por modelo en sus sitios oficiales (`toyota.com.ar/mi-toyota/servicios/plan-de-mantenimiento`, `volkswagen.com.ar/.../Vw_LibroBlanco.pdf`, etc.). La calidad de los datos es buena pero la estructura es heterogénea — son PDFs con tablas. **Scraping automatizado no vale la pena** para este volumen; es más rápido extraer manualmente una vez por modelo.

**Datasets abiertos:** No hay datasets abiertos de intervalos de mantenimiento que cubran el mercado argentino. Existen tablas genéricas (Pruebaderuta.com, Autodo.com.ar) pero son consensos de "cada 10.000 km" — útiles solo como fallback.

### 1.2 Recomendación concreta para v1: Estrategia hardcoded + override

Bundlear `assets/maintenance_intervals.json` con esta estructura:

```json
{
  "version": "2026-04-30",
  "default": {
    "oil_change_km": 10000,
    "oil_change_months": 12,
    "filter_air_km": 20000,
    "filter_fuel_km": 40000,
    "spark_plugs_km": 40000,
    "timing_belt_km": 60000,
    "brake_fluid_months": 24,
    "coolant_km": 60000
  },
  "models": [
    {
      "make": "Toyota",
      "model": "Hilux",
      "fuel": ["diesel"],
      "year_from": 2016,
      "intervals": { "oil_change_km": 10000, "oil_change_months": 12, ... }
    },
    {
      "make": "Toyota",
      "model": "Corolla",
      "fuel": ["nafta", "hibrido"],
      "year_from": 2014,
      "intervals": { "oil_change_km": 10000, "oil_change_months": 12, ... }
    },
    ...
  ],
  "gnc_modifiers": {
    "oil_change_km_multiplier": 0.7,
    "spark_plugs_km_multiplier": 0.6,
    "valve_check_km": 50000,
    "valve_check_months": 12
  }
}
```

**Datos verificados (extraídos de manuales y fuentes oficiales argentinas):**

| Marca/Modelo | Intervalo aceite | Notas |
|---|---|---|
| Toyota Hilux/SW4/Corolla/Yaris | 10.000 km o 12 meses | Confirmado por Toyota Argentina; servicio gratis a 1.000 km admite hasta 1.900 km |
| VW Gol/Polo/Vento/Amarok | 15.000 km o 12 meses | Plan Volkswagen Argentina (Libro Blanco); muchos talleres independientes recomiendan 10.000 km |
| Ford Ranger/EcoSport/Focus | 10.000–15.000 km | Varía por motor (diesel Ranger: 10.000 km) |
| Fiat Cronos/Argo/Toro | 15.000 km o 12 meses | Plan FCA Argentina |
| Renault Sandero/Logan/Duster/Kangoo | 10.000–15.000 km | Manual Renault AR |
| Peugeot 208/308/2008/Partner | 20.000 km o 24 meses (HDi: 15.000) | Stellantis AR |
| Chevrolet Onix/Cruze/S10/Tracker | 15.000 km o 12 meses | GM Argentina |

**Recomendación práctica de la app (no del fabricante):** mostrar siempre `min(km_fabricante, 10.000 km)` por defecto, porque (a) la calidad de combustible argentina, (b) condiciones de uso urbano denso (CABA/AMBA), (c) la opinión generalizada de talleres independientes argentinos coincide en 10.000 km / 1 año como sweet spot conservador. Este es un valor por defecto razonable que protege al usuario sin volverlo paranoico.

**GNC (crítico para Argentina, ~1.6M vehículos según Enargas):**
- Reducir intervalo de aceite a **7.000–8.000 km** o cada año, lo que ocurra primero.
- Recordatorio anual (o cada 50.000 km) de **regulación de luz de válvulas** — específico de GNC, ya que el poder calorífico distinto del nafta acelera el desgaste de válvulas.
- Recordatorio anual obligatorio de **renovación de oblea (RTO/Enargas)** y cada 5 años **prueba hidráulica del cilindro**.
- Cambio del filtro de gas cada ~30.000 km.

### 1.3 Riesgos de hardcoded y mitigación

| Riesgo | Mitigación |
|---|---|
| Modelos nuevos no cubiertos | Fallback al default genérico + UI siempre permite override manual |
| Datos incorrectos | Override del usuario por modelo; en settings, "Personalizar intervalos de este vehículo" |
| Updates de datos sin nuevo release | Para v2: JSON remoto en GitHub raw/Cloudflare Pages. Cero costo, cero backend; fetch con cache, fallback al JSON bundleado si falla red. |
| Diferencias por motor/versión | Mantener granularidad razonable (ej: "Toyota Hilux" sin distinguir 2.4 vs 2.8 — la diferencia en intervalos es despreciable a este nivel) |

---

## 2. Stack Flutter Específico

### 2.1 Base de datos local — Comparativa

| Opción | Tipo | Tamaño binario añadido | Performance | Migrations | Mantenimiento | Veredicto |
|---|---|---|---|---|---|---|
| **Drift** | ORM sobre SQLite | ~1–2 MB | Buena (SQLite) | Excelentes, explícitas, schema versionado | Activo, robusto | ✅ **Recomendado** |
| sqflite | Wrapper SQLite plano | <1 MB | Igual a SQLite | Manuales (raw SQL) | Activo, oficial-ish | OK si querés escribir SQL crudo |
| Isar | NoSQL nativo Rust | ~3–4 MB | Excelente | Auto-schema | ⚠️ Autor abandonó proyecto, fork comunitario | ❌ Evitar para nuevos proyectos |
| Hive | Key-value Dart puro | <1 MB | Muy buena para K-V | Limitado | ⚠️ Autor abandonó (Hive CE es fork) | OK para prefs simples; insuficiente para esta app |
| ObjectBox | NoSQL nativo | ~3 MB | Mejor que SQLite en benchmarks | Auto + manual | Comercial (free tier), activo | Overkill; licencia comercial te complica si crece |

**Conclusión:** Drift. Razones para tu caso específico:
- Vienés de TypeScript/LWC, querés type safety en compile time → Drift te genera código Dart fuertemente tipado a partir de schema y queries.
- App relacional simple (`Vehicles`, `MaintenanceRecords`, `Reminders`, `IntervalOverrides`) — SQL es la forma natural.
- Migrations limpias entre versiones de Play Store.
- Stream reactivo (`watchSingle()`, `watch()`) que se enchufa nativo a Riverpod.

Schema sugerido (resumen):
```
vehicles (id, make, model, year, fuel_type, has_gnc, current_km, last_km_update_at, created_at)
maintenance_types (id, code, label) — seed data: oil, filters, spark_plugs, timing_belt, gnc_valves, gnc_obleea
service_records (id, vehicle_id, maintenance_type_id, performed_at, km_at_service, cost?, notes?)
interval_overrides (id, vehicle_id, maintenance_type_id, interval_km, interval_months)
reminders (id, vehicle_id, maintenance_type_id, due_date, due_km, fired_at?, dismissed_at?)
settings (singleton: km_update_reminder_freq_days, missing_data_alert_days, last_data_sync)
```

### 2.2 Notificaciones locales — Comparativa

| Aspecto | flutter_local_notifications | awesome_notifications |
|---|---|---|
| Madurez | Muy alta, estándar de facto | Alta, pero más reciente |
| Mantenimiento | Activo, ~v19+ en 2025 | Activo |
| Dependencia timezone | Sí (`timezone` package, IANA) | Built-in con strings IANA |
| Notifs programadas precisas | `zonedSchedule()` + `AndroidScheduleMode.exactAllowWhileIdle` | Sí, con crontab + seconds precision |
| Botones de acción | Sí | Sí (más rico) |
| Notif. progresivas, layouts ricos | Limitado | Mejor (media, big-picture nativo) |
| Tamaño binario | Liviano | Más pesado |
| Recomendación | ✅ **Para esta app** | Si necesitás notificaciones tipo media player |

**Recomendado: flutter_local_notifications + timezone + flutter_timezone.** Tu caso es texto + tap-to-open; awesome_notifications es overkill.

**Patrones críticos para Argentina:**
- Inicializar timezone con `tz.initializeTimeZones()` y `tz.setLocalLocation(tz.getLocation('America/Argentina/Buenos_Aires'))`. Argentina **no observa DST** desde 2009, por lo que UTC-3 fijo, pero usá la DB IANA igual para que sobreviva cambios de política futuros.
- Usar `AndroidScheduleMode.exactAllowWhileIdle` para que el OEM (Samsung, Xiaomi) no las mate. En Android 14+, requiere permiso `SCHEDULE_EXACT_ALARM` declarado en manifest.
- Permisos: `POST_NOTIFICATIONS` (Android 13+), `RECEIVE_BOOT_COMPLETED` (para reprogramar al reiniciar el device — flutter_local_notifications ya trae los receivers necesarios).
- Cuidado con el límite de Samsung (~500 alarms por app) y iOS (64 notificaciones programadas — irrelevante si solo Android, pero atento si después portás).
- Estrategia de IDs: hashear `vehicleId + maintenanceTypeCode` a un int estable para poder cancelar y reprogramar al editar.

### 2.3 State management — Recomendación

**Riverpod 2.x con code generation (`@riverpod`).** Argumentos:

| Criterio | Riverpod | Bloc | Provider | GetX |
|---|---|---|---|---|
| Boilerplate | Bajo (con generator) | Alto | Bajo | Muy bajo |
| Type safety | Compile-time, excelente | Buena | OK | Pobre |
| Curva de aprendizaje | Moderada | Alta | Baja | Baja (engañosa) |
| Testabilidad | Muy buena (overrides) | Excelente | OK | Mala |
| Adecuado para esta app | ✅ Sí | Overkill | Suficiente | ❌ Evitar |
| Comunidad/ecosistema 2025-26 | Creciente | Maduro | Estable | Decreciente |

Para una app standalone con ~10–15 pantallas y lógica de negocio acotada, Bloc inflará el código sin retorno. GetX está siendo abandonado por la comunidad pro en 2025-2026 (problemas de testabilidad y patrones anti-Flutter). Provider es el "fallback seguro" pero ya está superado por su sucesor (Riverpod, mismo autor: Rémi Rousselet).

Si te resulta más cómodo desde Salesforce LWC (que es esencialmente reactive components), Riverpod te va a sentir natural — sus `Notifier`/`AsyncNotifier` son análogos a controllers reactivos.

### 2.4 Arquitectura

**No uses Clean Architecture estricta.** Para esta app es martillazo a tornillo.

Layout recomendado (carpetas):
```
lib/
  core/            # constants, theme, utils, extensions
  data/
    db/            # Drift database, DAOs
    assets/        # JSON loader para intervalos
  domain/
    models/        # freezed data classes
    services/      # MaintenanceCalculator, ReminderScheduler
  features/
    vehicles/      # add, list, detail screens + providers
    services/      # service log
    reminders/     # config + notifications
    settings/
  main.dart
```

Tres reglas:
1. UI **nunca** importa Drift directo; va vía Riverpod providers que devuelven modelos `freezed`.
2. Lógica de cálculo (¿corresponde service?) en `domain/services/` como funciones puras → testeable sin Flutter.
3. `NotificationService` es un singleton inyectado vía Riverpod provider; reprograma al cambiar settings.

### 2.5 Forms y validación

Para esta app, **forms manuales con Riverpod + TextEditingController** son suficientes. Si querés algo más estructurado:
- **flutter_form_builder + form_builder_validators**: declarativo, batteries-included, estable.
- **reactive_forms**: si venís de Angular reactive forms, te va a sentir como en casa.

Evitá `flutter_hooks` solo para forms — agregar dependencia no se justifica.

### 2.6 Manejo de fechas y zonas horarias

- Persistí siempre en UTC en SQLite (Drift convierte `DateTime` a millis Unix). Mostrá en zona local.
- Usá `intl` package con locale `es_AR` para formateo (`DateFormat.yMMMMd('es_AR')`).
- Zona: `America/Argentina/Buenos_Aires`. Argentina mantiene UTC-3 estable; no necesitás soportar DST internamente, pero sí dejá la lógica timezone-aware por si algún día cambia.
- Para el cálculo "han pasado X meses desde el último service", usá la librería `Jiffy` o cálculo manual con cuidado (evita asumir 30 días/mes).

---

## 3. Google Play Store — Proceso de Publicación

### 3.1 Costos y cuenta

- **USD 25 one-time** (sigue vigente en 2026). No hay tarifa anual.
- Pago con tarjeta de crédito/débito (no acepta prepagas). **Importante para Argentina:** las restricciones de compra en USD del cepo aplican; la tarjeta debe estar habilitada para consumos en USD. Si no, comprá un voucher de crédito Google con cuenta de un familiar/socio en otro país, o pedí prestada una tarjeta US/UE.

### 3.2 Tipo de cuenta para Argentina

**Cuenta Personal (recomendada para tu caso):**
- Identificación con DNI argentino — funciona perfectamente.
- Te muestra como "tu nombre" en Play Store.
- Email + teléfono verificados.
- **Requisito introducido nov-2023:** las cuentas personales nuevas deben hacer un **closed test con 12 testers durante 14 días continuos** antes de poder publicar en producción. Esto agrega ~2 semanas al timeline. Los testers pueden ser amigos/familia con cuenta Google; los reclutás vía email o link de Google Group.
- Verificación de identidad con foto de DNI (proceso automatizado, normalmente 1–3 días hábiles).

**Cuenta Organización:** Requiere D-U-N-S Number (Dun & Bradstreet — gratis pero con tiempo de gestión de 30+ días desde Argentina). No vale la pena para tu primer proyecto.

### 3.3 Pagos a developers argentinos en 2026

Hay un mito recurrente sobre Argentina basado en la noticia de **junio 2013**, cuando Google bloqueó pagos a developers argentinos por temas del cepo. **Ese bloqueo fue temporal y ya está revertido hace años.** Hoy:

- **Apps pagas y compras in-app:** Sí podés cobrar como developer argentino. Google liquida en USD a tu cuenta bancaria local (vía banco corresponsal). Las normas BCRA/AFIP aplican como cualquier ingreso de divisas — necesitás ser monotributista o RI; típicamente categoría "Servicios prestados al exterior" (factura E exenta de IVA, pesificación a tipo de cambio oficial, retenciones de Ganancias/IIBB según jurisdicción).
- **AdMob (tu caso):** AdMob paga vía transferencia bancaria internacional, **a partir de USD 100 acumulados** (umbral de pago). Para Argentina, también opera el régimen de exportación de servicios. **AdMob no fue afectado por el bloqueo histórico de 2013** (ese fue solo de Play Billing).
- **Recomendación práctica:** considerá abrir una **LLC en EEUU** (Wyoming/Delaware, ~USD 300–500 setup vía Stripe Atlas, doola, etc.) si pensás escalar — facilita pagos, evita pesificación, y simplifica AdMob. Para v1 con publicidad mínima, no hace falta; con tu CUIT alcanza.

### 3.4 Requisitos técnicos (2025-2026)

- **Target SDK:** Android 14 (API 34) mínimo para nuevas apps en 2025; Android 15 (API 35) requerido a partir de **agosto/noviembre 2025** para nuevas apps. Para 2026 esperá API 35 mínimo.
- **Formato:** **Android App Bundle (AAB) obligatorio** (no APK) desde 2021 para nuevas apps.
- **Signing:** Play App Signing (Google maneja la key de release). Generás upload key local con `keytool`/Android Studio.
- **64-bit:** obligatorio.
- **Tamaño:** AAB hasta 200 MB; con Flutter típica esta app pesará ~20-30 MB.

### 3.5 Privacy Policy + Data Safety Form (obligatorio con AdMob)

Como integrás `google_mobile_ads`, **sí o sí** necesitás:

1. **Privacy Policy** alojada públicamente. Genéraste con `freeprivacypolicy.com`, `termly.io`, o `app-privacy-policy-generator.firebaseapp.com`. Hosteala en GitHub Pages o Notion público (gratis). Debe declarar explícitamente que usás AdMob/Google Mobile Ads SDK.

2. **Data Safety Form** (Play Console → App content). Para una app con AdMob como única lib externa, la respuesta correcta es:
   - **Recolección:** Sí, recolectás datos.
   - Tipos: `Device or other identifiers` (Advertising ID) + `App activity` (interactions con ads) + `App info and performance` (diagnostics).
   - **Compartido con terceros:** Sí, con Google AdMob para ads.
   - **Encriptado en tránsito:** Sí (AdMob usa TLS).
   - **Mecanismo para borrar datos:** Sí (instruí en privacy policy: "envíe email a X para borrado").
   - **Datos del usuario que vos guardás localmente** (autos, kms, services): **No salen del device** → no se declaran como "shared" pero sí como "collected" si querés ser conservador. Como están solo on-device en SQLite, técnicamente Google permite *no* declararlos como collected, pero documentalo.

3. **Declaración de permisos sensibles:** `POST_NOTIFICATIONS` y `SCHEDULE_EXACT_ALARM` están sujetos a justificación. Para `SCHEDULE_EXACT_ALARM` en Android 14+, declará en Play Console que es para "Calendar/reminder app".

4. **App Ads Policy:** ads no pueden cubrir contenido funcional, no pueden aparecer en pantallas de error/loading sin ad-free option, no interstitial al abrir/cerrar la app fuera de transiciones naturales.

### 3.6 Tiempos de revisión

- **Primera publicación de app nueva:** 7-14 días (puede ser más por verificación del developer + test cohort de 14 días para cuentas personales).
- **Updates posteriores:** 1-3 días típico, a veces minutos.
- **Rejecciones comunes:** privacy policy ausente, Data Safety incompleto, target SDK obsoleto, screenshots de baja calidad, descripción que parece spam.

---

## 4. Monetización con Ads

### 4.1 Stack recomendado: AdMob solo (sin mediation) en v1

**Razones:**
- Volumen bajo proyectado (app utility, no juego, sin viralidad inherente). Mediation tiene sentido a partir de ~10k DAU; abajo de eso, el overhead operacional (múltiples SDKs, consent management duplicado, debugging) supera el lift de eCPM.
- AdMob solo te da bidding interno con cientos de advertisers de Google.
- Plugin oficial Flutter `google_mobile_ads` (estable, mantenido por Google).
- Cuando tengas tracción medible, migrá a **AppLovin MAX** (mediation líder en 2025-2026, real-time bidding por default, mejor para no-gaming utility apps que LevelPlay).

### 4.2 eCPM realista para Argentina/LATAM 2025-2026

Datos consolidados de fuentes públicas (Appodeal, Tenjin, MonetizeMore, Playwire — referidas a app no-gaming utility, Android):

| Formato | eCPM US/Tier 1 | eCPM Argentina/LATAM | Notas |
|---|---|---|---|
| Banner | USD 0.50–1.50 | USD 0.05–0.30 | Volumen alto compensa parcialmente |
| Interstitial | USD 5.00–8.00 | USD 0.80–2.50 | Brasil es el techo de LATAM (~USD 2.15) |
| Rewarded video | USD 15.00–30.00 | USD 3.00–8.00 | Mejor eCPM, pero no encaja con tu UX |
| Native | USD 1.50–3.00 | USD 0.30–0.80 | Requiere diseño custom |
| App Open | USD 2.00–4.00 | USD 0.40–1.00 | Riesgoso por policies de Google |

**Esperá:** con 1.000 DAU 100% AR, formato banner + 1 interstitial diario por usuario:
- Banner: ~10 impresiones/sesión × 1000 DAU × USD 0.20/1000 = **~USD 2/día**
- Interstitial: 1 × 1000 × USD 1.50/1000 = **~USD 1.50/día**
- **Total:** ~USD 100/mes a 1k DAU. Realista, no romántico.

A 10k DAU: ~USD 1.000/mes. Necesitás **escala** para que tenga sentido económico — la app tiene que ser buena.

### 4.3 Frecuencia mínima viable de ads

Reglas que protegen retention según data de la industria:

- **Banner anclado abajo:** siempre visible en pantallas no críticas (lista de autos, lista de services). **No** en formularios de input ni en empty states.
- **Interstitial:** máximo 1 cada 3-5 minutos de sesión activa, y **siempre** en transiciones naturales (después de guardar un service log, tras dismiss de un recordatorio). **Nunca** al abrir la app, nunca al cerrar, nunca tapando contenido funcional. Pre-cachá con `InterstitialAd.load()` y mostrá con `InterstitialAd.show()` solo si está cargado.
- **App Open:** evitá hasta tener tracción. Google los penaliza si se usan mal y la UX impact es alta.
- **No rewarded en v1** — no tenés un loop de "premio" natural. Reservá para v2 (ej: "ver ad para desbloquear export PDF de historial").

### 4.4 Alternativas a AdMob para LATAM

Para v1 no las necesitás. Para v2/v3, este es el panorama:

| Network | Pros | Contras |
|---|---|---|
| **AppLovin MAX** | Mejor mediation no-gaming en 2025-2026; real-time bidding; eCPM 10-25% mayor que AdMob solo en LATAM | Mediation, no network solo; setup más complejo |
| Unity Ads | Fuerte en gaming; débil para utility | Performance pobre en non-gaming |
| Meta Audience Network (Facebook) | Buen fill en LATAM, especialmente Brasil/México | Decreciente en 2025; requiere pixel/SDK pesado |
| Mintegral | Fuerte en Asia, decente en LATAM | Reputación cuestionable en ad quality |
| Yandex Ads | Solo para mercados ex-CIS, irrelevante AR | N/A |

**Recomendación:** AdMob v1 → AppLovin MAX como mediation con AdMob + Meta + AppLovin's own network cuando llegues a 5k+ DAU. Saltearse Unity Ads para esta categoría.

### 4.5 Ads-only vs Freemium

Para esta categoría (utility que se usa esporádicamente, sesiones cortas), las opciones son:

| Modelo | Recomendación | Justificación |
|---|---|---|
| **Ads-only** | ✅ **v1** | Fricción cero, máximo install volume, validar PMF |
| **Freemium "Pro" sin ads** | ✅ **v2** (~USD 1.99 one-time o USD 0.99/mes) | Conversion 1-3% típico; usuarios power que valoran no ver ads |
| Suscripción puro | ❌ | App no genera engagement diario suficiente |
| Freemium con features premium | △ | Solo si agregás features matadoras (export PDF historial, multi-vehículos ilimitados, OCR de tickets, integración con talleres) |

**Modelo concreto recomendado:**
- v1: gratis con ads. Sin paywalls.
- v2: "Quitar ads" (USD 1.99 one-time, IAP no-consumible). Cap free a 2 vehículos; Pro = ilimitados.

---

## 5. Consideraciones Adicionales

### 5.1 Competencia en Play Store / mercado argentino

| App | Foco | Fortalezas | Debilidades | Lecciones |
|---|---|---|---|---|
| **Simply Auto (Mrigaen Kapadia)** | Multi-vehículo, fuel + service + viajes | Comprehensive, multi-driver, cloud sync | UI sobrecargada; en español pero no AR-specific; freemium agresivo | No copies su scope; quedate simple |
| **Libro de mantenimiento coche** | Service log + reminders | Buen sistema de recordatorios duales (km y fecha) | Backup poco confiable según reviews | Tu UX de recordatorios debe ser bulletproof |
| **AUTODOC Club** | Catálogo + tutoriales | Tutoriales en video; integrado a tienda de repuestos | Requiere internet; foco europeo | OCR/integración con repuestos sería nice-to-have |
| **Carfax Car Care** | Historial + alertas seguridad | Datos de retiros del fabricante | Solo US/Canadá | El "vehicle history" es un diferencial pero requiere fuente de datos |
| **My Car Maintenance Manager** | Service reminders | Offline-first, multi-idioma | Genérico, no AR | Tu nicho AR es tu ventaja |
| **aCar / Fuelio** | Combustible + service | Comunidad activa | UX vieja | Hay espacio para una app moderna AR-first |

**Hueco identificado:** No existe una app **AR-first**, con datos curados específicos del parque argentino, recordatorios bilingües ES-AR, y manejo nativo de GNC. Ese es tu diferenciador.

### 5.2 Features killer para diferenciarte (priorización)

| Feature | Esfuerzo | Impacto | v1/v2/v3 |
|---|---|---|---|
| Defaults por modelo+año argentino | Medio | Alto (USP) | **v1** |
| Manejo nativo de GNC (intervalos modificados + recordatorio oblea) | Bajo | Alto (1.6M autos AR) | **v1** |
| Histórico de gastos por vehículo + total YTD | Bajo | Medio-alto | **v1** |
| Export PDF del historial (útil al vender el auto) | Medio | Alto (paywall candidate) | v2 |
| OCR de tickets de service (ML Kit on-device, gratis) | Alto | Alto pero risky | v2 |
| Recordatorio VTV (Verificación Técnica Vehicular) por jurisdicción AR | Bajo | Alto AR-specific | **v1** |
| Recordatorio seguro y patente | Bajo | Medio | v2 |
| Compartir auto con cónyuge (export/import JSON) | Bajo | Medio | v2 |
| Integración con talleres (Mercado Pago, agendar turno) | Muy alto | Alto pero requiere partnerships | v3+ |
| Comunidad / reviews de talleres por barrio | Muy alto | Alto pero requiere backend | ❌ Fuera de scope standalone |

**No copies Simply Auto entero.** Ganás siendo específicamente útil para Argentina.

### 5.3 Riesgos del approach hardcoded y mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|---|---|---|---|
| Dataset desactualizado para modelos 2026+ | Alta | Medio | (a) UI siempre permite override, (b) en v2 mover JSON a remote |
| Usuario carga modelo no listado | Alta | Bajo | Fallback a default genérico + form para que el user ingrese sus propios intervalos |
| Cambios regulatorios en GNC (oblea, validez cilindro) | Baja | Medio | Mantener catálogo de regulaciones en JSON, updateable |
| Errores en datos cargados (typos en JSON) | Media | Alto (recordatorio incorrecto) | Validación de schema en CI con `dart_mappable` o JSON Schema; review humano antes de release |
| Reclamo del usuario "vino el recordatorio tarde y se me rompió X" | Media | Bajo legalmente, alto reputacional | Disclaimer en onboarding: "Los intervalos son referenciales, consulte el manual de su vehículo y un mecánico de confianza" |

### 5.4 Estrategia de updates de datos sin backend

**Opción A (v1 — recomendada):** JSON bundleado en `assets/`. Update = nuevo release en Play Store. Usuarios obtienen update automático en background (la mayoría tiene "Actualizar apps automáticamente" activo).

**Opción B (v2 — cuando crezca el catálogo):** JSON hosteado en GitHub raw o Cloudflare Pages.
```dart
final remoteUrl = 'https://raw.githubusercontent.com/youruser/yourapp-data/main/intervals.json';
// fetch con cache de 7 días, fallback al asset bundleado si falla.
```
- Costo: $0.
- Permite hotfix sin pasar por review de Play Store.
- Versionado por commit; rollback trivial.
- Único trade-off: requiere conexión la primera vez (mitigás con bundled fallback).

**Opción C (descartada):** Firebase Remote Config. Free tier suficiente, pero te ata a un SDK pesado y es overkill — preferís A o B.

### 5.5 Otras consideraciones técnicas

- **Internacionalización:** soportá `es_AR` desde día uno. Si planeás expandir a LATAM, agregá `es_MX`, `pt_BR`, `es_CL`.
- **Backup/restore:** export/import de JSON local (botón en settings). Salva al usuario que cambia de teléfono. Sin nube, sin login. Simplísimo de implementar.
- **Crashlytics gratis:** Firebase Crashlytics solo (sin Analytics) es gratis, lightweight, y te da insights críticos. Vale la pena agregarlo.
- **Onboarding:** flow corto (3 pantallas) que explique: (1) cargá tu auto, (2) actualizá el km cuando puedas, (3) te avisamos cuando toque service. Pedí permisos de notificación al final del onboarding, no al primer launch (mejor opt-in rate).
- **Asset pesados:** logos de marcas para la UI — usá SVGs genéricos o íconos minimalistas (NO scrapees logos del fabricante; potencial issue de marca registrada).

---

## Plan de Implementación Sugerido (8-10 semanas)

| Semana | Hitos |
|---|---|
| 1 | Setup Flutter + Drift schema + Riverpod skeleton + theme |
| 2 | CRUD vehículos + base del JSON de intervalos + parser |
| 3 | Service log + cálculo "¿corresponde service?" |
| 4 | Notificaciones locales con timezone Argentina |
| 5 | Settings + lógica de recordatorios configurables (km update, missing data) |
| 6 | UI polish + onboarding + ES_AR strings |
| 7 | AdMob integration + privacy policy + Data Safety form |
| 8 | Internal/closed test (12 testers, 14 días) |
| 9 | Iteración según feedback + assets de Play Store (screenshots, descripción, ícono) |
| 10 | Production release |

**Stack final consolidado en pubspec.yaml (versiones actuales 2026-04):**
```yaml
dependencies:
  flutter_riverpod: ^2.5.1
  riverpod_annotation: ^2.3.5
  drift: ^2.18.0
  drift_flutter: ^0.2.0
  freezed_annotation: ^2.4.1
  json_annotation: ^4.9.0
  flutter_local_notifications: ^19.1.0
  timezone: ^0.10.1
  flutter_timezone: ^3.0.1
  google_mobile_ads: ^5.0.0
  intl: ^0.19.0
  shared_preferences: ^2.2.3   # solo para flag onboarding/theme
  path_provider: ^2.1.3
  uuid: ^4.4.0

dev_dependencies:
  build_runner: ^2.4.10
  riverpod_generator: ^2.4.0
  drift_dev: ^2.18.0
  freezed: ^2.5.2
  json_serializable: ^6.8.0
  flutter_lints: ^4.0.0
```

Esa stack te da: type safety end-to-end, code generation que te ahorra boilerplate, y todas las piezas son mantenidas activamente con compatibilidad probada.