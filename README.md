#  Servicio de Limpieza y Optimización para Windows

**Autor:** Sergio Leonardo Marquez Mancinas  
**Versión:** 2.1.1 (rama `develop`)  
**Compatibilidad:** Windows 10 / Windows 11  
**Lenguaje:** Batch (.bat)

---

##  Descripción

Script de limpieza automatizada para Windows que permite liberar espacio en disco y mantener el sistema optimizado. A diferencia de otras herramientas, **cada paso pide confirmación al usuario** antes de ejecutarse, mostrando información clara sobre qué se va a borrar, dónde está ubicado y el nivel de riesgo.

**Novedades en la v2.1.1:**
- **Listado visual paginado ("chorizo"):** Muestra en pantalla los archivos que se van a eliminar, con pausas breves cada 25 archivos para que el usuario vea el progreso en tiempo real.
- **Transparencia total:** El script muestra el progreso en tiempo real (escaneo previo, listado, eliminación y escaneo posterior).
- **Conteo por bloque:** Informa cuántos archivos y carpetas se encontraron y cuántos se eliminaron en cada sección.
- **Resumen final detallado:** Incluye un desglose por bloque y un gran total acumulado.
- **Cálculo de espacio blindado:** Usa valor absoluto para mostrar siempre un número positivo, incluso si el sistema escribe datos mientras el script corre.
- **Banner ASCII:** Un detalle visual que le da identidad al asistente de limpieza.
- **Cierre controlado:** Pausa visible al final para que el usuario pueda leer el resumen con tranquilidad.

---

##  Bloques de limpieza

| Bloque | Nombre | Qué hace | Riesgo |
|--------|--------|----------|--------|
| 1 | Temporales del usuario | Borra archivos temporales de `AppData\Local\Temp` | Ninguno |
| 2 | Temporales del sistema | Borra temporales de `C:\Windows\Temp` | Ninguno |
| 3 | Papelera de reciclaje | Vacía la papelera de todas las unidades | Alto (irreversible) |
| 4 | Carpeta de Descargas | Borra todo el contenido de `Downloads` | Muy alto (irreversible) |
| 5 | Caché de DNS | Limpia la caché de direcciones IP | Ninguno |
| 6 | Caché de navegadores | Limpia caché de Chrome, Edge y Firefox | Bajo |
| 7 | Descargas de Windows Update | Borra paquetes de actualizaciones ya instaladas | Medio |

---

##  Requisitos

- Windows 10 o Windows 11
- Ejecutar el script **como Administrador** (clic derecho → "Ejecutar como administrador")
- PowerShell habilitado (para el cálculo de espacio y la papelera; si no está disponible, el script usa un método alternativo)

---

##  Cómo usar

1. Descarga el archivo `Servicio_limpieza.bat`.
2. Haz clic derecho sobre él y selecciona **"Ejecutar como administrador"**.
3. El asistente te mostrará cada bloque con su descripción.
4. Escribe `S` para ejecutar el bloque o `N` para omitirlo.
5. Observa cómo el script escanea, lista, elimina y te muestra el conteo en cada sección.
6. Al final verás un resumen con el espacio liberado, el desglose por bloque y el gran total.

---

##  Advertencias importantes

- **Bloque 3 (Papelera):** Los archivos eliminados no se pueden recuperar.
- **Bloque 4 (Descargas):** Borra TODO el contenido de la carpeta de Descargas. Asegúrate de mover archivos importantes antes de ejecutarlo.
- **Bloque 7 (Windows Update):** No lo ejecutes si Windows está descargando o instalando una actualización en ese momento.
- **Archivos en uso:** Es normal que algunos archivos no se puedan borrar (porque están siendo usados por el sistema o por programas abiertos). El script lo refleja en el conteo final.

---

##  Convención de versiones

Este proyecto sigue una convención propia basada en tres niveles:

| Nivel | Ejemplo | Significado |
|-------|---------|-------------|
| **Mayor** | v2.x.x → v3.0.0 | Cambios gigantescos o reestructuración completa |
| **Medio** | v2.1.x → v2.2.0 | Actualizaciones o mejoras no tan significativas ("lavado completo") |
| **Menor / Debug** | v2.1.0 → v2.1.1 | Corrección de errores puntuales, blindajes o ajustes menores |

---

##  Roadmap

### Versión 2.1.1 (actual - rama `develop`)
- Listado paginado de archivos por bloque (pausa cada 25 archivos)
- Conteo de archivos y carpetas por bloque
- Desglose y gran total en el resumen final
- Cálculo de espacio con valor absoluto (siempre positivo)
- Banner ASCII
- Cierre visible con pausa antes de salir

### Versión 2.2.0 / 3.0.0 (futura)
- Refactorización con subrutinas (`call :funcion`) para reducir el tamaño del código
- Filtro de antigüedad para Descargas (borrar solo archivos +30 días)
- Limpieza de perfiles múltiples de Chrome/Edge
- Modo silencioso (sin confirmaciones) para automatización
- Limpieza de caché de Microsoft Store
- Registro de log de limpieza
- Conteo de archivos no eliminados (en uso) por bloque

---

##  Licencia

Este proyecto está bajo la licencia **MIT**. Consulta el archivo `LICENSE` para más detalles.

---

##  Autor

**Sergio Leonardo Marquez Mancinas**