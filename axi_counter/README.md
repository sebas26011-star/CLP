# Nuevo diseño: contador AXI4-Lite

Esta carpeta inicia la conversión del contador a un periférico AXI4-Lite, separado de los proyectos UART/VIO anteriores. Las fuentes originales no se modifican.

## Estado de esta etapa

- `rtl/counter_axi_lite.vhd` implementa un esclavo AXI4-Lite de 32 bits y un contador de 8 bits.
- `create_project.tcl` crea un proyecto Vivado aislado para sintetizar el RTL del periférico en la parte `xc7z010clg400-1`.
- La integración con ZYNQ7 PS en Block Design, la publicación como IP reutilizable, VIO/ILA y la aplicación Vitis quedan para etapas posteriores.

## Mapa de registros

Las direcciones son offsets de byte. Cada registro ocupa 32 bits.

| Offset | Registro | Acceso | Definición |
|---:|---|---|---|
| `0x00` | CONTROL | R/W | Bit 0 habilita el conteo; bit 1 selecciona dirección (`1` ascendente, `0` descendente); escribir `1` en bit 2 reinicia el contador y el divisor. |
| `0x04` | COUNT | R/W | Bits `[7:0]` contienen el contador. Una escritura carga un valor inicial. |
| `0x08` | PERIOD | R/W | Ciclos entre incrementos/decrementos; valor inicial 125 000 000 con reloj de 125 MHz. No se acepta cero. |
| `0x0C` | STATUS | R | Bits 0/1 reflejan enable/dirección; bit 2 es el pulso de tick. |
| `0x10` | ID | R | Constante `0x434E5401` (`CNT`, versión 1). |

Las escrituras usan `WSTRB` por byte. El esclavo mantiene como máximo una respuesta de escritura y una de lectura pendientes. `BRESP` y `RRESP` son `OKAY`.

## Crear el proyecto Vivado

Desde la raíz del repositorio:

```tcl
vivado -mode batch -source axi_counter/create_project.tcl
```

El ejecutable Vivado no está disponible en el entorno local actual, así que no pude generar ni sintetizar el proyecto aquí.

## Próximas etapas

1. Sintetizar y revisar este esclavo en Vivado y validar las transacciones AXI con un banco de pruebas.
2. Empaquetarlo como IP personalizado y conectarlo a `M_AXI_GP0` del ZYNQ7 PS en un Block Design.
3. Añadir ILA/VIO y comprobar los accesos desde una aplicación Vitis en el hardware remoto.
