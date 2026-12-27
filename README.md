#  Servicio de Limpieza y Optimización para Windows

**Autor:** Sergio Leonardo Marquez Mancinas  
**Versión:** 1.1  
**Compatibilidad:** Windows 10 / Windows 11  
**Lenguaje:** Batch (.bat)

---

##  Descripción

Script de limpieza automatizada para Windows que permite liberar espacio en disco y mantener el sistema optimizado. A diferencia de otras herramientas, **cada paso pide confirmación al usuario** antes de ejecutarse, mostrando información clara sobre qué se va a borrar, dónde está ubicado y el nivel de riesgo.

Ideal para usuarios que quieren limpiar su PC sin instalar aplicaciones de terceros y con control total sobre lo que se elimina.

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

1. Descarga el archivo `Limpieza_Windows_v1.1.bat`.
2. Haz clic derecho sobre él y selecciona **"Ejecutar como administrador"**.
3. El asistente te mostrará cada bloque con su descripción.
4. Escribe `S` para ejecutar el bloque o `N` para omitirlo.
5. Al final verás un resumen con el espacio liberado.

---

##  Advertencias importantes

- **Bloque 3 (Papelera):** Los archivos eliminados no se pueden recuperar.
- **Bloque 4 (Descargas):** Borra TODO el contenido de la carpeta de Descargas. Asegúrate de mover archivos importantes antes de ejecutarlo.
- **Bloque 7 (Windows Update):** No lo ejecutes si Windows está descargando o instalando una actualización en ese momento.

---

##  Roadmap

### Versión 1.1 (actual)
- 7 bloques de limpieza con confirmación individual
- Cálculo de espacio liberado
- Compatibilidad con Windows 10 y 11
- Plan B para papelera si PowerShell no está disponible

### Versión 2.0 (futura)
- Filtro de antigüedad para Descargas (ej. borrar solo archivos +30 días)
- Limpieza de perfiles múltiples de Chrome/Edge
- Modo silencioso (sin confirmaciones) para automatización
- Limpieza de caché de Microsoft Store
- Registro de log de limpieza

---

##  Licencia

Este proyecto está bajo la licencia **MIT**. Consulta el archivo `LICENSE` para más detalles.

---

##  Autor

**Sergio Leonardo Marquez Mancinas**