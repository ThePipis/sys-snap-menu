# 🖥️ Sys Snap Menu: Gestión de Snapshots LVM para Ubuntu Server

![License](https://img.shields.io/badge/license-MIT-blue.svg) ![Bash](https://img.shields.io/badge/language-Bash-green.svg) ![Ubuntu](https://img.shields.io/badge/os-Ubuntu-orange.svg)

¡Bienvenido! Este proyecto te ofrece un **menú interactivo** súper fácil de usar para gestionar "Puntos de Restauración" (Snapshots) en tu servidor Ubuntu. 🛡️

¿Vas a hacer un cambio peligroso en tu servidor? 😰  
1. Crea un **Snapshot** (Commit). 📸
2. Haz tus cambios. 🛠️
3. ¿Salió mal? **Restaura** (Reset) y vuelve atrás en segundos. ⏪
4. ¿Salió bien? **Acepta** (Accept) y libera espacio. ✅

---

## 📋 Requisitos Previos

Antes de empezar, asegúrate de tener:
1.  **Ubuntu Server** instalado. 🐧
2.  **LVM** (Logical Volume Manager) configurado en tu disco. (La mayoría de instalaciones server lo tienen).
3.  Espacio libre en tu grupo de volumen (`vg0` por defecto).

> ⚠️ **NOTA IMPORTANTE SOBRE NOMBRES LVM**:
> Los scripts vienen configurados para usar el grupo de volumen `vg0` y el volumen lógico `lv_root`.
> Si instalaste Ubuntu con los valores por defecto, es probable que se llamen `ubuntu-vg` y `ubuntu-lv`.
> **¡No te preocupes!** En la sección de instalación te enseñamos cómo ajustarlo automáticamente. 🔧

---

## 🚀 Instalación en 3 Pasos (Copiar y Pegar)

Abre tu terminal (SSH o local) y sigue estos pasos. Hecho para principiantes. 😉

### Paso 1: Descargar el código
Primero, instalamos `git` (si no lo tienes) y descargamos este repositorio.

```bash
# Actualiza tu lista de paquetes (opcional pero recomendado)
sudo apt update

# Instala Git
sudo apt install -y git

# Clona (descarga) este repositorio en tu carpeta actual
git clone https://github.com/ThePipis/sys-snap-menu.git

# Entra en la carpeta descargada
cd sys-snap-menu
```

### Paso 2: Verificar y Ajustar Nombres LVM (¡CRUCIAL! READ THIS) 👀
Vamos a ver cómo se llaman tus discos. Ejecuta esto:

```bash
sudo vgs
```
*Busca una columna bajo "VG". ¿Dice `vg0` o `ubuntu-vg`?*

Ahora ejecuta:
```bash
sudo lvs
```
*Busca una columna bajo "LV". ¿Dice `lv_root` o `ubuntu-lv`?*

🔴 **SI TUS NOMBRES SON DIFERENTES** (ej. `ubuntu-vg` y `ubuntu-lv`), ejecuta estos comandos mágicos para arreglar los scripts automáticamente antes de instalar. Si tus nombres son `vg0` y `lv_root`, **salta este bloque**.

```bash
# 🛠️ SOLO EJECUTAR SI TUS NOMBRES NO SON vg0 / lv_root
# Reemplaza 'ubuntu-vg' y 'ubuntu-lv' por LOS QUE TÚ TENGAS si son distintos.

# Ejemplo para instalación estándar de Ubuntu:
grep -rl "vg0" scripts/ | xargs sed -i 's/vg0/ubuntu-vg/g'
grep -rl "lv_root" scripts/ | xargs sed -i 's/lv_root/ubuntu-lv/g'

echo "✅ Scripts actualizados con tus nombres de LVM."
```

### Paso 3: Instalar el Menú
Ahora sí, instalamos las herramientas en tu sistema.

```bash
# Da permisos de ejecución al instalador
chmod +x install.sh

# Ejecuta el instalador
./install.sh
```
*Si ves un mensaje `== OK`, ¡Felicidades! Ya está instalado.* 🎉

---

## 🎮 Cómo Usar (El Menú Mágico)

Para usar la herramienta, simplemente escribe el siguiente comando en cualquier momento:

```bash
sudo sys-menu
```

Verás una pantalla como esta:

```text
SYS-MENU  (LVM snapshots + etckeeper)  -> 'git commit/reset'
============================================================
Estado actual (vg0): 100G total | 40G libre | usado 60G | estado: OK
Libre: [██████████░░░░░░░░░░░░░░░] 40% libre

Opciones:
  1) Commit (crear snapshot antes de cambios) 📸
  2) Reset  (rollback a snapshot + reboot) ⏪
  3) Accept (borrar snapshot si te gustó el cambio) ✅
  4) List   (listar snapshots + máximo detalle) 📃
  5) Health (estado proactivo: espacio, snapshots) 🏥
  0) Salir 👋
```

### 📸 Opción 1: Commit (Crear Punto de Restauración)
Úsalo **ANTES** de instalar algo peligroso o editar configuraciones críticas.
1. Selecciona `1`.
2. Escribe una nota corta (ej: "Instalando Nginx").
3. ¡Listo! El sistema guardó una foto de tu disco.

### ⏪ Opción 2: Reset (Volver al Pasado)
¿Rompiste algo? 😱 No hay problema.
1. Selecciona `2`.
2. Elige el snapshot al que quieres volver (verás la fecha y tu nota).
3. Escribe `ROLLBACK` para confirmar.
4. El servidor se **reiniciará** automáticamente y volverá a estar exactamente como antes. 🎩✨

### ✅ Opción 3: Accept (Confirmar Cambios)
Si todo salió bien y ya no necesitas volver atrás, borra el snapshot para liberar espacio.
1. Selecciona `3`.
2. Elige el snapshot a borrar.
3. Escribe `YES`.
4. Espacio liberado. 🗑️

---

## 🗑️ Desinstalación

¿Ya no lo quieres? 😢 Simplemente ejecuta:

```bash
# Entra a la carpeta si no estás ahí
cd sys-snap-menu

# Ejecuta el desinstalador
sudo ./uninstall.sh
```

---

Hecho con ❤️ para SysAdmins que quieren dormir tranquilos. 😴 zZz