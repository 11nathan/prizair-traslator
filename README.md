<!-- Modified by Prizair. Original copyright and Apache-2.0 license apply. -->
# Prizair Traslator

Aplicación de escritorio para interpretación en directo, subtítulos bilingües y actas de reuniones. Escucha el audio que se reproduce en el equipo para trabajar con reuniones en herramientas como Google Meet, Zoom y Microsoft Teams.

La primera versión del fork con identidad de Prizair es para macOS. Las carpetas de Windows, Linux, Android e iOS conservan los puertos de Cicada como base.

## Compilar en macOS

Requiere las herramientas de Xcode. Desde la raíz del repositorio, ejecuta:

```bash
scripts/test.sh
scripts/build.sh
```

La compilación de desarrollo queda en `build/Prizair Traslator.app`. Para preparar los archivos de distribución de macOS, usa `scripts/package.sh` con tus credenciales de firma y notarización.

La traducción utiliza el proveedor que configures en la app. La función de enlaces para compartir reuniones usa el servicio de Cicada incluido en el proyecto original.

## Créditos

Prizair Traslator se basa en [Cicada](https://github.com/wquguru/cicada). El repositorio conserva la [licencia Apache 2.0](LICENSE), los [avisos de atribución](NOTICE) y el historial del proyecto original. [Documentación original de Cicada](https://github.com/wquguru/cicada#readme).
