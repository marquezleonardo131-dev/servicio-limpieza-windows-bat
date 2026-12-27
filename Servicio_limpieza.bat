@echo off
title Servicio de Limpieza y Optimizacion - v1.1
color 0A
chcp 65001 >nul
setlocal EnableDelayedExpansion

:: ===================================================
::    AUTOR: Sergio Leonardo Marquez Mancinas
::    VERSION: 1.1
::    DESCRIPCION: Servicio de limpieza y optimizacion
::                 para Windows 10/11
:: ===================================================

echo ===================================================
echo    SERVICIO DE LIMPIEZA DEL SISTEMA - v1.1
echo    Autor: Sergio Leonardo Marquez Mancinas
echo ===================================================
echo.
echo Este asistente te mostrara que hara antes de borrar.
echo Tu decides si ejecutarlo o saltarlo escribiendo S o N.
echo.

:: Guardar espacio libre inicial del disco C: (en GB)
for /f "usebackq delims=" %%a in (`powershell -NoProfile -Command "[math]::Round((Get-PSDrive C).Free/1GB,2)" 2^>nul`) do set "LIBRE_INICIAL=%%a"

:: Variable general para el resumen
set "ESPACIO_TOTAL_LIBERADO=0"

echo ===================================================
echo    INICIANDO ASISTENTE DE LIMPIEZA
echo ===================================================
echo.

:BLOQUE1
echo [BLOQUE 1] ARCHIVOS TEMPORALES DEL USUARIO
echo ---------------------------------------------------
echo QUE HACE: Borra los archivos temporales de tu cuenta.
echo UBICACION: C:\Users\%username%\AppData\Local\Temp
echo QUE BORRA: Archivos .tmp, logs, instaladores viejos.
echo RIESGO: Ninguno. Windows los vuelve a crear.
echo.
set /p "resp=¿Ejecutar limpieza de temporales del usuario? (S/N): "
if /i not "!resp!"=="S" (
    echo.
    echo [OMITIDO] El usuario decidio no limpiar los temporales.
    echo.
    goto :BLOQUE2
)

echo Ejecutando limpieza...
del /f /s /q "%temp%\*.*" >nul 2>&1
for /d %%i in ("%temp%\*") do rd /s /q "%%i" >nul 2>&1
echo [OK] Temporales del usuario limpiados.
echo.

:BLOQUE2
echo [BLOQUE 2] ARCHIVOS TEMPORALES DEL SISTEMA
echo ---------------------------------------------------
echo QUE HACE: Borra temporales de Windows y servicios.
echo UBICACION: C:\Windows\Temp
echo QUE BORRA: Logs de instaladores, temporales de actualizaciones,
echo            archivos de desinstalacion viejos.
echo RIESGO: Ninguno. Requiere permisos de Administrador.
echo.
set /p "resp=¿Ejecutar limpieza de temporales del sistema? (S/N): "
if /i not "!resp!"=="S" (
    echo.
    echo [OMITIDO] El usuario decidio no limpiar los temporales del sistema.
    echo.
    goto :BLOQUE3
)

echo Ejecutando limpieza...
del /f /s /q "%windir%\Temp\*.*" >nul 2>&1
for /d %%i in ("%windir%\Temp\*") do rd /s /q "%%i" >nul 2>&1
echo [OK] Temporales del sistema limpiados.
echo.

:BLOQUE3
echo [BLOQUE 3] PAPELERA DE RECICLAJE
echo ---------------------------------------------------
echo QUE HACE: Vacia por completo la Papelera de Reciclaje.
echo UBICACION: Carpetas $Recycle.Bin de todas las unidades.
echo QUE BORRA: Todos los archivos que enviaste a la papelera
echo            y que aun no has eliminado definitivamente.
echo RIESGO: Alto si tienes archivos importantes ahi.
echo         Asegurate de que no necesitas nada de la papelera.
echo.
set /p "resp=¿Vaciar la Papelera de Reciclaje? (S/N): "
if /i not "!resp!"=="S" (
    echo.
    echo [OMITIDO] El usuario decidio conservar la papelera.
    echo.
    goto :BLOQUE4
)

echo Vaciando papelera...
powershell -NoProfile -Command "Clear-RecycleBin -Force -ErrorAction SilentlyContinue" >nul 2>&1

if errorlevel 1 (
    echo Asegurando limpieza con metodo alternativo...
    del /f /s /q "C:\$Recycle.Bin\*.*" >nul 2>&1
    for /d %%i in ("C:\$Recycle.Bin\*") do rd /s /q "%%i" >nul 2>&1
    echo [OK] Papelera vaciada con metodo alternativo.
) else (
    echo [OK] Papelera de reciclaje vaciada.
)
echo.

:BLOQUE4
echo [BLOQUE 4] LIMPIEZA DE LA CARPETA DE DESCARGAS
echo ---------------------------------------------------
echo QUE HACE: Borra todos los archivos dentro de tu carpeta
echo            de Descargas (Downloads).
echo UBICACION: %userprofile%\Downloads
echo QUE BORRA: TODO lo que tengas en Descargas (instaladores,
echo            documentos, fotos, archivos comprimidos, etc.).
echo RIESGO: MUY ALTO. Esta accion es irreversible y no pasa
echo         por la Papelera de Reciclaje. Si tienes archivos
echo         importantes ahi, muevelos antes de continuar.
echo.
set /p "resp=¿Estas seguro de borrar TODO en Descargas? (S/N): "
if /i not "!resp!"=="S" (
    echo.
    echo [OMITIDO] El usuario decidio conservar sus Descargas.
    echo.
    goto :BLOQUE5
)

echo Borrando archivos de Descargas...
del /f /s /q "%userprofile%\Downloads\*.*" >nul 2>&1
for /d %%i in ("%userprofile%\Downloads\*") do rd /s /q "%%i" >nul 2>&1
echo [OK] Carpeta de Descargas limpiada.
echo.

:BLOQUE5
echo [BLOQUE 5] CACHE DE DNS
echo ---------------------------------------------------
echo QUE HACE: Limpia la cache de direcciones IP que Windows
echo            guarda para acelerar la navegacion.
echo UBICACION: Memoria interna de Windows (no ocupa disco).
echo QUE BORRA: Solo la libreta de contactos de internet.
echo            NO borra archivos personales ni historial.
echo RIESGO: Ninguno. La proxima vez que visites una web,
echo         Windows consultara el DNS de nuevo (un poco mas
echo         lento una vez, luego normal).
echo.
set /p "resp=¿Limpiar la cache de DNS? (S/N): "
if /i not "!resp!"=="S" (
    echo.
    echo [OMITIDO] El usuario decidio conservar la cache de DNS.
    echo.
    goto :BLOQUE6
)

echo Limpiando cache de DNS...
ipconfig /flushdns >nul 2>&1
echo [OK] Cache de DNS limpiada.
echo.

:BLOQUE6
echo [BLOQUE 6] CACHE DE NAVEGADORES
echo ---------------------------------------------------
echo QUE HACE: Borra archivos temporales de paginas web
echo            (imagenes, videos, scripts) de los navegadores.
echo QUE BORRA: Solo cache temporal. NO borra contraseñas,
echo            historial, marcadores ni extensiones.
echo RIESGO: Bajo. Algunas paginas cargaran un poco mas lento
echo         la primera vez que las visites.
echo.

:: --- Google Chrome ---
if exist "%localappdata%\Google\Chrome\User Data\Default\Cache" (
    set /p "resp=¿Limpiar cache de Google Chrome? (S/N): "
    if /i "!resp!"=="S" (
        del /f /s /q "%localappdata%\Google\Chrome\User Data\Default\Cache\*.*" >nul 2>&1
        for /d %%i in ("%localappdata%\Google\Chrome\User Data\Default\Cache\*") do rd /s /q "%%i" >nul 2>&1
        echo [OK] Cache de Chrome limpiada.
    ) else (
        echo [OMITIDO] Cache de Chrome conservada.
    )
) else (
    echo [INFO] Google Chrome no detectado o sin cache.
)

:: --- Microsoft Edge ---
if exist "%localappdata%\Microsoft\Edge\User Data\Default\Cache" (
    set /p "resp=¿Limpiar cache de Microsoft Edge? (S/N): "
    if /i "!resp!"=="S" (
        del /f /s /q "%localappdata%\Microsoft\Edge\User Data\Default\Cache\*.*" >nul 2>&1
        for /d %%i in ("%localappdata%\Microsoft\Edge\User Data\Default\Cache\*") do rd /s /q "%%i" >nul 2>&1
        echo [OK] Cache de Edge limpiada.
    ) else (
        echo [OMITIDO] Cache de Edge conservada.
    )
) else (
    echo [INFO] Microsoft Edge no detectado o sin cache.
)

:: --- Mozilla Firefox ---
if exist "%localappdata%\Mozilla\Firefox\Profiles" (
    set /p "resp=¿Limpiar cache de Mozilla Firefox? (S/N): "
    if /i "!resp!"=="S" (
        for /d %%p in ("%localappdata%\Mozilla\Firefox\Profiles\*") do (
            if exist "%%p\cache2" (
                del /f /s /q "%%p\cache2\*.*" >nul 2>&1
                for /d %%i in ("%%p\cache2\*") do rd /s /q "%%i" >nul 2>&1
            )
        )
        echo [OK] Cache de Firefox limpiada.
    ) else (
        echo [OMITIDO] Cache de Firefox conservada.
    )
) else (
    echo [INFO] Mozilla Firefox no detectado o sin cache.
)
echo.

:BLOQUE7
echo [BLOQUE 7] DESCARGAS DE WINDOWS UPDATE
echo ---------------------------------------------------
echo QUE HACE: Borra archivos de actualizaciones ya instaladas.
echo UBICACION: C:\Windows\SoftwareDistribution\Download
echo QUE BORRA: Paquetes de actualizaciones viejas que Windows
echo            ya instalo pero dejo ahi ocupando espacio.
echo RIESGO: Medio. NO ejecutar si Windows esta descargando
echo         o instalando una actualizacion en este momento.
echo         Si tienes actualizaciones pendientes, hazlas
echo         primero y luego ejecuta este bloque.
echo.
set /p "resp=¿Limpiar descargas de Windows Update? (S/N): "
if /i not "!resp!"=="S" (
    echo.
    echo [OMITIDO] El usuario decidio conservar las descargas de Update.
    echo.
    goto :BLOQUE8
)

echo Limpiando descargas de Windows Update...
del /f /s /q "%windir%\SoftwareDistribution\Download\*.*" >nul 2>&1
for /d %%i in ("%windir%\SoftwareDistribution\Download\*") do rd /s /q "%%i" >nul 2>&1
echo [OK] Descargas de Windows Update limpiadas.
echo.

:BLOQUE8
echo.
echo ===================================================
echo    RESUMEN FINAL DE LA LIMPIEZA
echo ===================================================
echo.
echo Calculando espacio liberado...
echo.

if defined LIBRE_INICIAL (
    for /f "usebackq delims=" %%a in (`powershell -NoProfile -Command "[math]::Round((Get-PSDrive C).Free/1GB - %LIBRE_INICIAL%,2)" 2^>nul`) do set "DIFERENCIA=%%a"
) else (
    set "DIFERENCIA="
)

if defined DIFERENCIA (
    echo Espacio libre inicial: %LIBRE_INICIAL% GB
    echo Espacio liberado aprox: %DIFERENCIA% GB
) else (
    echo No se pudo calcular el espacio liberado.
    echo Puedes verificarlo manualmente en "Este equipo".
)
echo.
echo ===================================================
echo    ¡LIMPIEZA FINALIZADA CON EXITO!
echo ===================================================
echo.
echo Gracias por usar el Servicio de Limpieza.
echo Autor: Sergio Leonardo Marquez Mancinas
echo Recuerda ejecutar este script como Administrador
echo para mejores resultados.
echo.
pause >nul
exit /b