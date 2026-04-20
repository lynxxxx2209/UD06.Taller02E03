# Retro Gaming Vault

Proyecto de ejemplo para transformar datos XML validados en páginas web HTML generadas desde BaseX.

## Archivos

- `retro_vault.xml`: Inventario de retro gaming.
- `retro_vault.xsd`: Esquema XML para validar `retro_vault.xml`.
- `query1_hardware_antes_1985.xqy`: Consulta 1 - hardware antes de 1985.
- `query2_estado_conservacion_5.xqy`: Consulta 2 - informe de objetos en estado 5.
- `query3_certificado_por_serial.xqy`: Consulta 3 - certificado por serial.
- `styles.css`: CSS Vanilla con Grid y Flexbox.
- `index.html`: Ejemplo de salida HTML generada.

## Objetivo

Convertir la información validada del XML en páginas HTML listas para el usuario final. Si el dato no cumple el contrato XSD, BaseX debe detener el proceso y no generar el archivo.

## Validación y ejecución en BaseX

Todos los scripts usan `validate strict` para forzar la validación del XML antes de continuar.

### 1) Consulta 1: Hardware antes de 1985

```bash
basex -b output-path="C:/Users/TuUsuario/Desktop/proyecto/hardware_antes_1985.html" query1_hardware_antes_1985.xqy
```

### 2) Consulta 2: Estado de conservación 5

```bash
basex -b output-path="C:/Users/TuUsuario/Desktop/proyecto/estado_conservacion_5.html" query2_estado_conservacion_5.xqy
```

### 3) Consulta 3: Certificado por Serial Number

```bash
basex -b serial="SN-000001#MA" -b output-path="C:/Users/TuUsuario/Desktop/proyecto/certificado_SN-000001-MA.html" query3_certificado_por_serial.xqy
```

> Usa siempre rutas absolutas para `file:write(...)` y no escribas en carpetas protegidas del sistema.

## Por qué esta solución es correcta

- Declara el namespace de archivo: `declare namespace file = "http://expath.org/ns/file";`
- Cada script valida el XML con `validate strict` antes de procesar.
- Usa `file:write()` con serialización HTML5.
- Omite la declaración XML: `omit-xml-declaration = "yes"`.
- Define `encoding = "UTF-8"`.

## HTML semántico

El HTML generado utiliza:

- `<html lang="es">`
- `<header>` para el logo y el título.
- `<nav>` para enlaces o navegación en la página principal.
- `<main>` como contenedor del contenido principal.
- `<section>` y `<article>` para agrupar ítems.
- `<footer>` para créditos y notas de certificación.

## CSS

El archivo `styles.css` contiene:

- Reset básico con `* { margin:0; padding:0; box-sizing:border-box; }`.
- Grid para la cuadrícula de tarjetas.
- Flexbox para alinear el header, el nav y los metadatos.
- Variables CSS (`:root`) para una paleta retro y tipografía consistente.

## Seguimiento de cambios

Este repositorio está preparado para usarse con Git. Se recomienda trabajar en commits incrementales:

1. `datos y esquema`
2. `scripts XQuery`
3. `estilos y páginas de salida`
4. `ajustes de documentación`

Una sola entrega final sin historia de commits no cumple el estándar de seguimiento técnico.
