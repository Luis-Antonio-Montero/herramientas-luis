# TOOLBOX — Kit Multifunción (Flutter)

Aplicación Flutter con 8 vistas que consumen distintas APIs públicas, hecha
para la tarea del curso. Requiere **Flutter SDK** + **Visual Studio Code**
(extensiones Flutter y Dart).

## Concepto de diseño

La app sigue un lenguaje visual propio llamado **"TOOLBOX"**: como la app es
literalmente una caja de herramientas de utilidades, cada vista se presenta
como una **ficha de catálogo de taller** numerada (N.01, N.02...), con una
paleta oscura tipo taller nocturno, acento naranja "tool orange" (el naranja
característico de las cajas de herramientas), tipografía técnica
(Space Grotesk + JetBrains Mono para los códigos/datos) y detalles tipo
"plano técnico" (esquinas de blueprint) en la portada. Esto reemplaza el
Material Design genérico por algo con identidad propia y coherente en las
8 vistas.

## Vistas incluidas

| # | Vista | Descripción | API |
|---|-------|-------------|-----|
| 1 | Home | Foto de caja de herramientas + menú de navegación | — |
| 2 | Género | Predice el género según el nombre (azul = masculino, rosa = femenino) | `api.genderize.io` |
| 3 | Edad | Predice la edad y la categoriza en Joven / Adulto / Anciano con imagen | `api.agify.io` |
| 4 | Universidades | Lista universidades por país (nombre, dominio, sitio web) | `adamix.net/proxy.php` |
| 5 | Clima RD | Clima actual de Santo Domingo para el día en curso | `api.open-meteo.com` (sin API key) |
| 6 | Pokémon | Foto, experiencia base, habilidades y sonido (cry) | `pokeapi.co` |
| 7 | Noticias WordPress | Logo, título y resumen de las 3 últimas noticias + link "Visitar" | WP REST API (`/wp-json/wp/v2/posts`) |
| 8 | Acerca de mí | Foto y datos de contacto | — |

## Requisitos previos

- Flutter SDK instalado (`flutter --version`)
- Visual Studio Code con las extensiones **Flutter** y **Dart**
- Un emulador Android/iOS o dispositivo físico conectado

## Cómo correr el proyecto

```bash
flutter pub get
flutter run
```

## Configurar el ícono de la app (tu foto)

El ícono YA está configurado con la foto real de Luis en `assets/icon/icon.png`
y `flutter_launcher_icons` ya apunta a ese archivo en `pubspec.yaml`. Solo
falta generarlo en tu máquina:

```bash
flutter pub get
dart run flutter_launcher_icons
```

Esto reemplaza automáticamente los íconos de Android e iOS con la foto.

## Poner el nombre "Herramientas Luis" en el launcher del celular

El nombre visible de la app en el launcher (debajo del ícono) **no** sale
de `pubspec.yaml` ni de `main.dart` — sale de un archivo nativo que se
genera cuando corres `flutter create .`. Después de correr ese comando,
edita lo siguiente:

**Android** — abre `android/app/src/main/AndroidManifest.xml` y busca la
línea `android:label`, cámbiala por:

```xml
android:label="Herramientas Luis"
```

**iOS** (si vas a compilar para iPhone) — abre `ios/Runner/Info.plist` y
cambia el valor de `CFBundleDisplayName` (y `CFBundleName` si existe) por:

```xml
<key>CFBundleDisplayName</key>
<string>Herramientas Luis</string>
```

Después de cualquiera de estos cambios, vuelve a correr `flutter run` para
ver el nombre nuevo reflejado (a veces hay que desinstalar la app del
emulador primero para que refresque el nombre y el ícono).

## Configurar la vista "Acerca de mí"

Edita `lib/screens/about_screen.dart` y reemplaza:
- Nombre completo
- Descripción
- Correo, teléfono, LinkedIn, GitHub

## Configurar la vista de WordPress (punto 7)

Edita `lib/screens/wordpress_screen.dart` y cambia la constante `_baseUrl`
por el sitio WordPress que publicaste en el foro del curso (debe tener la
REST API habilitada, es decir, responder en `TU_SITIO/wp-json/wp/v2/posts`).

```dart
static const _baseUrl = 'https://tu-sitio-wordpress.com';
```

No olvides publicar la URL del sitio elegido en el foro:
https://aulavirtual.itla.edu.do/mod/forum/view.php?id=101978

## Estructura del proyecto

```
lib/
  main.dart                     # Rutas y tema
  services/
    api_service.dart            # Todas las llamadas HTTP a las APIs
  widgets/
    common_widgets.dart         # Botón de carga y mensaje de error reutilizables
  screens/
    home_screen.dart            # Vista 1
    gender_screen.dart          # Vista 2
    age_screen.dart             # Vista 3
    universities_screen.dart    # Vista 4
    weather_screen.dart         # Vista 5
    pokemon_screen.dart         # Vista 6
    wordpress_screen.dart       # Vista 7
    about_screen.dart           # Vista 8
assets/
  icon/icon.png                 # Ícono de la app (reemplazar por tu foto)
```

## Subir a un controlador de versiones (GitHub)

El repositorio ya está inicializado localmente con `git init` y un commit
inicial. Para subirlo a GitHub:

```bash
git remote add origin https://github.com/TU_USUARIO/itla-multi-app.git
git branch -M main
git push -u origin main
```

## Notas técnicas

- El clima usa **Open-Meteo**, que no requiere API key, con las coordenadas
  de Santo Domingo (18.4861, -69.9312).
- El sonido de Pokémon usa el paquete `audioplayers` reproduciendo la URL de
  `cries.latest` que entrega PokeAPI.
- Los enlaces (universidades, noticias, contacto) se abren con `url_launcher`.
