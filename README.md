# Kitty Random Background

Abre Kitty con una imagen de fondo elegida al azar en cada ejecución del atajo de Hyprland. El lanzador pasa la imagen directamente a Kitty, sin usar control remoto desde fish.

![example](./img/xample.png)


## Requisitos

- Linux con Bash 4+
- Kitty instalado
- Hyprland usando la configuración Lua que carga `~/.config/hypr/custom/variables.lua`
- Fondos JPG, JPEG, PNG o WebP en la carpeta de imágenes indicada abajo

## Instalación con un comando

```bash
curl -fsSL https://raw.githubusercontent.com/pasaldo/kitty-random-background/main/install.sh | bash
```

El instalador:

1. Coloca `kitty-random-bg` en `~/.local/bin`.
2. Crea la carpeta `~/Imágenes/background kitty` si todavía no existe.
3. Agrega un bloque marcado a `~/.config/hypr/custom/variables.lua`, sin reemplazar su contenido preexistente.

Copia tus imágenes JPG, JPEG, PNG o WebP a la carpeta creada. Luego recarga Hyprland:

```bash
hyprctl reload
```

Los atajos de terminal configurados en este setup (`Super+Enter`, `Super+T` y `Ctrl+Alt+T`) usarán el lanzador.

## Configuración

Por defecto, el instalador crea y el lanzador busca imágenes en:

```text
~/Imágenes/background kitty
```

Para elegir otra carpeta, indícala durante la instalación:

```bash
KITTY_RANDOM_BG_DIR="$HOME/Pictures/wallpapers" bash install.sh
```

La opción de entorno `KITTY_RANDOM_BG_RAW_BASE_URL` también permite usar un fork o mirror:

```bash
curl -fsSL https://raw.githubusercontent.com/pasaldo/kitty-random-background/main/install.sh \
  | KITTY_RANDOM_BG_RAW_BASE_URL=https://raw.githubusercontent.com/USUARIO/REPOSITORIO/main bash
```

El fondo usa `background_image_layout=cscaled` y `background_tint=0.85`. Para pasar argumentos extra a Kitty, ejecútalo directamente:

```bash
~/.local/bin/kitty-random-bg --title "Terminal"
```

## Desinstalar

Desde un checkout del repositorio:

```bash
bash uninstall.sh
```

Esto quita el lanzador y solo el bloque marcado que agregó el instalador.

## Seguridad

Revisa el contenido de `install.sh` antes de ejecutarlo con `curl | bash`. La instalación requiere acceso de escritura a `~/.local/bin` y `~/.config/hypr/custom/variables.lua`.
