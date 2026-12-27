@echo off
title Servicio de Limpieza y Optimizacion - v2.1.1
color 0A
chcp 65001 >nul
setlocal EnableDelayedExpansion

:: ===================================================
::    AUTOR: Sergio Leonardo Marquez Mancinas
::    VERSION: 2.1.1
::    DESCRIPCION: Servicio de limpieza y optimizacion
::                 para Windows 10/11 con transparencia
::                 y conteo por bloque.
:: ===================================================

:: ===================================================
::    DECLARACION DE VARIABLES (BLOQUE 0 - INTERNO)
:: ===================================================

:: Variables generales
set "LIBRE_INICIAL=0"
set "DIFERENCIA=0"

:: Variable auxiliar para paginacion
set "contador=0"

:: Bloque 1: Temporales del usuario
set "B1_ARCH_ANTES=0"
set "B1_ARCH_DESPUES=0"
set "B1_ARCH_ELIM=0"
set "B1_CARP_ANTES=0"
set "B1_CARP_DESPUES=0"
set "B1_CARP_ELIM=0"

:: Bloque 2: Temporales del sistema
set "B2_ARCH_ANTES=0"
set "B2_ARCH_DESPUES=0"
set "B2_ARCH_ELIM=0"
set "B2_CARP_ANTES=0"
set "B2_CARP_DESPUES=0"
set "B2_CARP_ELIM=0"

:: Bloque 3: Papelera de reciclaje
set "B3_ARCH_ANTES=0"
set "B3_ARCH_DESPUES=0"
set "B3_ARCH_ELIM=0"

:: Bloque 4: Descargas
set "B4_ARCH_ANTES=0"
set "B4_ARCH_DESPUES=0"
set "B4_ARCH_ELIM=0"
set "B4_CARP_ANTES=0"
set "B4_CARP_DESPUES=0"
set "B4_CARP_ELIM=0"

:: Bloque 6: Cache de navegadores
set "B6_CHROME_ANTES=0"
set "B6_CHROME_DESPUES=0"
set "B6_CHROME_ELIM=0"
set "B6_EDGE_ANTES=0"
set "B6_EDGE_DESPUES=0"
set "B6_EDGE_ELIM=0"
set "B6_FIREFOX_ANTES=0"
set "B6_FIREFOX_DESPUES=0"
set "B6_FIREFOX_ELIM=0"
set "B6_TOTAL_ELIM=0"

:: Bloque 7: Windows Update
set "B7_ARCH_ANTES=0"
set "B7_ARCH_DESPUES=0"
set "B7_ARCH_ELIM=0"
set "B7_CARP_ANTES=0"
set "B7_CARP_DESPUES=0"
set "B7_CARP_ELIM=0"

:: Totales para el resumen final
set "TOTAL_ARCH_ELIM=0"
set "TOTAL_CARP_ELIM=0"

echo ===================================================
echo    SERVICIO DE LIMPIEZA DEL SISTEMA - v2.1.1
echo    Autor: Sergio Leonardo Marquez Mancinas
echo ===================================================
echo.
echo          .--'  .-------.  '--
echo         /     /  .---.  \     \
echo        ^|     ^|  /     \  ^|     ^|
echo         \    ^|  ^|     ^|  ^|    /
echo          '--/   ^|     ^|   \--'
echo            /  .-'-----'-.  \
echo           /  /  .-----.  \  \
echo          /  /  /       \  \  \
echo         '--'  /         \  '--'
echo.
echo Este asistente te mostrara que hara antes de borrar.
echo Tu decides si ejecutarlo o saltarlo escribiendo S o N.
echo.

:: Guardar espacio libre inicial del disco C: (en GB)
for /f "usebackq delims=" %%a in (`powershell -NoProfile -Command "[math]::Round((Get-PSDrive C).Free/1GB,2)" 2^>nul`) do set "LIBRE_INICIAL=%%a"

echo ===================================================
echo    INICIANDO ASISTENTE DE LIMPIEZA
echo ===================================================
echo.

:BLOQUE1
echo [BLOQUE 1] ARCHIVOS TEMPORALES DEL USUARIO
echo ---------------------------------------------------
echo QUE HACE: Borra los archivos temporales de tu cuenta.
echo UBICACION: %temp%
echo QUE BORRA: Archivos .tmp, logs, instaladores viejos.
echo RIESGO: Ninguno. Windows los vuelve a crear.
echo.
set /p "resp=¿Ejecutar limpieza de temporales del usuario? (S/N): "
if /i not "!resp!"=="S" (
    echo.
    echo [OMITIDO] El usuario decidio no limpiar los temporales.
    echo.
    set "B1_ARCH_ELIM=0"
    set "B1_CARP_ELIM=0"
    goto :BLOQUE2
)

echo.
echo ---------------------------------------------------
echo Iniciando escaneo en: %temp%
echo Esto puede tardar unos segundos...
echo ---------------------------------------------------
echo.

:: Conteo previo
for /f %%c in ('dir /b /s /a-d "%temp%" 2^>nul ^| find /c /v ""') do set "B1_ARCH_ANTES=%%c"
for /f %%c in ('dir /b /s /ad "%temp%" 2^>nul ^| find /c /v ""') do set "B1_CARP_ANTES=%%c"

echo Archivos encontrados: !B1_ARCH_ANTES!
echo Subcarpetas encontradas: !B1_CARP_ANTES!
echo.

:: Listado completo paginado (pausa cada 25 archivos)
echo ---------------------------------------------------
echo Listado de archivos temporales:
echo ---------------------------------------------------
set "contador=0"

for /r "%temp%" %%f in (*.*) do (
    echo   %%~nxf
    set /a contador+=1
    if !contador! EQU 25 (
        echo   --- pausa breve ---
        ping -n 2 127.0.0.1 >nul
        set "contador=0"
    )
)
echo ---------------------------------------------------
echo.

echo Eliminando archivos temporales...
del /f /s /q "%temp%\*.*" >nul 2>&1
for /d %%i in ("%temp%\*") do rd /s /q "%%i" >nul 2>&1

:: Conteo posterior
for /f %%c in ('dir /b /s /a-d "%temp%" 2^>nul ^| find /c /v ""') do set "B1_ARCH_DESPUES=%%c"
for /f %%c in ('dir /b /s /ad "%temp%" 2^>nul ^| find /c /v ""') do set "B1_CARP_DESPUES=%%c"

set /a "B1_ARCH_ELIM=!B1_ARCH_ANTES! - !B1_ARCH_DESPUES!"
set /a "B1_CARP_ELIM=!B1_CARP_ANTES! - !B1_CARP_DESPUES!"
if !B1_ARCH_ELIM! LSS 0 set "B1_ARCH_ELIM=0"
if !B1_CARP_ELIM! LSS 0 set "B1_CARP_ELIM=0"

echo.
echo ===================================================
echo [OK] SECCION 1 COMPLETADA
echo ===================================================
echo Archivos eliminados: !B1_ARCH_ELIM! de !B1_ARCH_ANTES! encontrados
echo Carpetas eliminadas: !B1_CARP_ELIM! de !B1_CARP_ANTES! encontradas
echo ===================================================
echo.

:BLOQUE2
echo [BLOQUE 2] ARCHIVOS TEMPORALES DEL SISTEMA
echo ---------------------------------------------------
echo QUE HACE: Borra temporales de Windows y servicios.
echo UBICACION: %windir%\Temp
echo QUE BORRA: Logs de instaladores, temporales de actualizaciones,
echo            archivos de desinstalacion viejos.
echo RIESGO: Ninguno. Requiere permisos de Administrador.
echo.
set /p "resp=¿Ejecutar limpieza de temporales del sistema? (S/N): "
if /i not "!resp!"=="S" (
    echo.
    echo [OMITIDO] El usuario decidio no limpiar los temporales del sistema.
    echo.
    set "B2_ARCH_ELIM=0"
    set "B2_CARP_ELIM=0"
    goto :BLOQUE3
)

echo.
echo ---------------------------------------------------
echo Iniciando escaneo en: %windir%\Temp
echo Esto puede tardar unos segundos...
echo ---------------------------------------------------
echo.

:: Conteo previo
for /f %%c in ('dir /b /s /a-d "%windir%\Temp" 2^>nul ^| find /c /v ""') do set "B2_ARCH_ANTES=%%c"
for /f %%c in ('dir /b /s /ad "%windir%\Temp" 2^>nul ^| find /c /v ""') do set "B2_CARP_ANTES=%%c"

echo Archivos encontrados: !B2_ARCH_ANTES!
echo Subcarpetas encontradas: !B2_CARP_ANTES!
echo.

:: Listado completo paginado (pausa cada 25 archivos)
echo ---------------------------------------------------
echo Listado de archivos temporales del sistema:
echo ---------------------------------------------------
set "contador=0"

for /r "%windir%\Temp" %%f in (*.*) do (
    echo   %%~nxf
    set /a contador+=1
    if !contador! EQU 25 (
        echo   --- pausa breve ---
        ping -n 2 127.0.0.1 >nul
        set "contador=0"
    )
)
echo ---------------------------------------------------
echo.

echo Eliminando archivos temporales del sistema...
del /f /s /q "%windir%\Temp\*.*" >nul 2>&1
for /d %%i in ("%windir%\Temp\*") do rd /s /q "%%i" >nul 2>&1

:: Conteo posterior
for /f %%c in ('dir /b /s /a-d "%windir%\Temp" 2^>nul ^| find /c /v ""') do set "B2_ARCH_DESPUES=%%c"
for /f %%c in ('dir /b /s /ad "%windir%\Temp" 2^>nul ^| find /c /v ""') do set "B2_CARP_DESPUES=%%c"

set /a "B2_ARCH_ELIM=!B2_ARCH_ANTES! - !B2_ARCH_DESPUES!"
set /a "B2_CARP_ELIM=!B2_CARP_ANTES! - !B2_CARP_DESPUES!"
if !B2_ARCH_ELIM! LSS 0 set "B2_ARCH_ELIM=0"
if !B2_CARP_ELIM! LSS 0 set "B2_CARP_ELIM=0"

echo.
echo ===================================================
echo [OK] SECCION 2 COMPLETADA
echo ===================================================
echo Archivos eliminados: !B2_ARCH_ELIM! de !B2_ARCH_ANTES! encontrados
echo Carpetas eliminadas: !B2_CARP_ELIM! de !B2_CARP_ANTES! encontradas
echo ===================================================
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
    set "B3_ARCH_ELIM=0"
    goto :BLOQUE4
)

echo.
echo ---------------------------------------------------
echo Iniciando escaneo en la Papelera de Reciclaje...
echo Esto puede tardar unos segundos...
echo ---------------------------------------------------
echo.

:: Conteo previo
for /f %%c in ('dir /b /s /a-d "C:\$Recycle.Bin" 2^>nul ^| find /c /v ""') do set "B3_ARCH_ANTES=%%c"

echo Archivos encontrados en papelera: !B3_ARCH_ANTES!
echo.

:: Listado paginado usando dir /b /s /a-d
echo ---------------------------------------------------
echo Listado de archivos en la papelera (paginado):
echo ---------------------------------------------------
set "contador=0"

for /f "delims=" %%f in ('dir /b /s /a-d "C:\$Recycle.Bin" 2^>nul') do (
    echo   %%~nxf
    set /a contador+=1
    if !contador! EQU 25 (
        echo   --- pausa breve ---
        ping -n 2 127.0.0.1 >nul
        set "contador=0"
    )
)
echo ---------------------------------------------------
echo.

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

:: Conteo posterior
for /f %%c in ('dir /b /s /a-d "C:\$Recycle.Bin" 2^>nul ^| find /c /v ""') do set "B3_ARCH_DESPUES=%%c"

set /a "B3_ARCH_ELIM=!B3_ARCH_ANTES! - !B3_ARCH_DESPUES!"
if !B3_ARCH_ELIM! LSS 0 set "B3_ARCH_ELIM=0"

echo.
echo ===================================================
echo [OK] SECCION 3 COMPLETADA
echo ===================================================
echo Archivos eliminados: !B3_ARCH_ELIM! de !B3_ARCH_ANTES! encontrados
echo ===================================================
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
    set "B4_ARCH_ELIM=0"
    set "B4_CARP_ELIM=0"
    goto :BLOQUE5
)

echo.
echo ---------------------------------------------------
echo Iniciando escaneo en: %userprofile%\Downloads
echo Esto puede tardar unos segundos...
echo ---------------------------------------------------
echo.

:: Conteo previo
for /f %%c in ('dir /b /s /a-d "%userprofile%\Downloads" 2^>nul ^| find /c /v ""') do set "B4_ARCH_ANTES=%%c"
for /f %%c in ('dir /b /s /ad "%userprofile%\Downloads" 2^>nul ^| find /c /v ""') do set "B4_CARP_ANTES=%%c"

echo Archivos encontrados: !B4_ARCH_ANTES!
echo Subcarpetas encontradas: !B4_CARP_ANTES!
echo.

:: Listado completo paginado (pausa cada 25 archivos)
echo ---------------------------------------------------
echo Listado de archivos en Descargas:
echo ---------------------------------------------------
set "contador=0"

for /r "%userprofile%\Downloads" %%f in (*.*) do (
    echo   %%~nxf
    set /a contador+=1
    if !contador! EQU 25 (
        echo   --- pausa breve ---
        ping -n 2 127.0.0.1 >nul
        set "contador=0"
    )
)
echo ---------------------------------------------------
echo.

echo Eliminando archivos de Descargas...
del /f /s /q "%userprofile%\Downloads\*.*" >nul 2>&1
for /d %%i in ("%userprofile%\Downloads\*") do rd /s /q "%%i" >nul 2>&1

:: Conteo posterior
for /f %%c in ('dir /b /s /a-d "%userprofile%\Downloads" 2^>nul ^| find /c /v ""') do set "B4_ARCH_DESPUES=%%c"
for /f %%c in ('dir /b /s /ad "%userprofile%\Downloads" 2^>nul ^| find /c /v ""') do set "B4_CARP_DESPUES=%%c"

set /a "B4_ARCH_ELIM=!B4_ARCH_ANTES! - !B4_ARCH_DESPUES!"
set /a "B4_CARP_ELIM=!B4_CARP_ANTES! - !B4_CARP_DESPUES!"
if !B4_ARCH_ELIM! LSS 0 set "B4_ARCH_ELIM=0"
if !B4_CARP_ELIM! LSS 0 set "B4_CARP_ELIM=0"

echo.
echo ===================================================
echo [OK] SECCION 4 COMPLETADA
echo ===================================================
echo Archivos eliminados: !B4_ARCH_ELIM! de !B4_ARCH_ANTES! encontrados
echo Carpetas eliminadas: !B4_CARP_ELIM! de !B4_CARP_ANTES! encontradas
echo ===================================================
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

echo.
echo ---------------------------------------------------
echo Ejecutando: ipconfig /flushdns
echo Limpiando registros de DNS en memoria...
echo ---------------------------------------------------
ipconfig /flushdns >nul 2>&1

echo.
echo ===================================================
echo [OK] SECCION 5 COMPLETADA
echo ===================================================
echo Proceso: Cache de DNS vaciada correctamente.
echo Nota: Este proceso es en memoria, no libera espacio en disco.
echo ===================================================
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

:: ===================================================
:: --- GOOGLE CHROME ---
:: ===================================================
if exist "%localappdata%\Google\Chrome\User Data\Default\Cache" (
    echo ---------------------------------------------------
    echo [NAVEGADOR] Google Chrome detectado.
    echo UBICACION: %localappdata%\Google\Chrome\User Data\Default\Cache
    echo.
    set /p "resp=¿Limpiar cache de Google Chrome? (S/N): "
    if /i "!resp!"=="S" (
        echo Escaneando cache de Chrome...
        for /f %%c in ('dir /b /s /a-d "%localappdata%\Google\Chrome\User Data\Default\Cache" 2^>nul ^| find /c /v ""') do set "B6_CHROME_ANTES=%%c"
        echo Archivos en cache encontrados: !B6_CHROME_ANTES!
        echo.
        echo ---------------------------------------------------
        echo Listado de cache de Chrome:
        echo ---------------------------------------------------
        set "contador=0"
        for /r "%localappdata%\Google\Chrome\User Data\Default\Cache" %%f in (*.*) do (
            echo   %%~nxf
            set /a contador+=1
            if !contador! EQU 25 (
                echo   --- pausa breve ---
                ping -n 2 127.0.0.1 >nul
                set "contador=0"
            )
        )
        echo ---------------------------------------------------
        echo.
        echo Eliminando cache de Chrome...
        del /f /s /q "%localappdata%\Google\Chrome\User Data\Default\Cache\*.*" >nul 2>&1
        for /d %%i in ("%localappdata%\Google\Chrome\User Data\Default\Cache\*") do rd /s /q "%%i" >nul 2>&1
        for /f %%c in ('dir /b /s /a-d "%localappdata%\Google\Chrome\User Data\Default\Cache" 2^>nul ^| find /c /v ""') do set "B6_CHROME_DESPUES=%%c"
        set /a "B6_CHROME_ELIM=!B6_CHROME_ANTES! - !B6_CHROME_DESPUES!"
        if !B6_CHROME_ELIM! LSS 0 set "B6_CHROME_ELIM=0"
        echo.
        echo [OK] Chrome: !B6_CHROME_ELIM! archivos eliminados de !B6_CHROME_ANTES! encontrados.
    ) else (
        echo [OMITIDO] Cache de Chrome conservada.
        set "B6_CHROME_ELIM=0"
    )
) else (
    echo [INFO] Google Chrome no detectado o sin cache.
    set "B6_CHROME_ELIM=0"
)

:: ===================================================
:: --- MICROSOFT EDGE ---
:: ===================================================
if exist "%localappdata%\Microsoft\Edge\User Data\Default\Cache" (
    echo ---------------------------------------------------
    echo [NAVEGADOR] Microsoft Edge detectado.
    echo UBICACION: %localappdata%\Microsoft\Edge\User Data\Default\Cache
    echo.
    set /p "resp=¿Limpiar cache de Microsoft Edge? (S/N): "
    if /i "!resp!"=="S" (
        echo Escaneando cache de Edge...
        for /f %%c in ('dir /b /s /a-d "%localappdata%\Microsoft\Edge\User Data\Default\Cache" 2^>nul ^| find /c /v ""') do set "B6_EDGE_ANTES=%%c"
        echo Archivos en cache encontrados: !B6_EDGE_ANTES!
        echo.
        echo ---------------------------------------------------
        echo Listado de cache de Edge:
        echo ---------------------------------------------------
        set "contador=0"
        for /r "%localappdata%\Microsoft\Edge\User Data\Default\Cache" %%f in (*.*) do (
            echo   %%~nxf
            set /a contador+=1
            if !contador! EQU 25 (
                echo   --- pausa breve ---
                ping -n 2 127.0.0.1 >nul
                set "contador=0"
            )
        )
        echo ---------------------------------------------------
        echo.
        echo Eliminando cache de Edge...
        del /f /s /q "%localappdata%\Microsoft\Edge\User Data\Default\Cache\*.*" >nul 2>&1
        for /d %%i in ("%localappdata%\Microsoft\Edge\User Data\Default\Cache\*") do rd /s /q "%%i" >nul 2>&1
        for /f %%c in ('dir /b /s /a-d "%localappdata%\Microsoft\Edge\User Data\Default\Cache" 2^>nul ^| find /c /v ""') do set "B6_EDGE_DESPUES=%%c"
        set /a "B6_EDGE_ELIM=!B6_EDGE_ANTES! - !B6_EDGE_DESPUES!"
        if !B6_EDGE_ELIM! LSS 0 set "B6_EDGE_ELIM=0"
        echo.
        echo [OK] Edge: !B6_EDGE_ELIM! archivos eliminados de !B6_EDGE_ANTES! encontrados.
    ) else (
        echo [OMITIDO] Cache de Edge conservada.
        set "B6_EDGE_ELIM=0"
    )
) else (
    echo [INFO] Microsoft Edge no detectado o sin cache.
    set "B6_EDGE_ELIM=0"
)

:: ===================================================
:: --- MOZILLA FIREFOX ---
:: ===================================================
if exist "%localappdata%\Mozilla\Firefox\Profiles" (
    echo ---------------------------------------------------
    echo [NAVEGADOR] Mozilla Firefox detectado.
    echo UBICACION: %localappdata%\Mozilla\Firefox\Profiles\*\cache2
    echo.
    set /p "resp=¿Limpiar cache de Mozilla Firefox? (S/N): "
    if /i "!resp!"=="S" (
        echo Escaneando cache de Firefox...
        for /f %%c in ('dir /b /s /a-d "%localappdata%\Mozilla\Firefox\Profiles\*\cache2" 2^>nul ^| find /c /v ""') do set "B6_FIREFOX_ANTES=%%c"
        echo Archivos en cache encontrados: !B6_FIREFOX_ANTES!
        echo.
        echo ---------------------------------------------------
        echo Listado de cache de Firefox:
        echo ---------------------------------------------------
        set "contador=0"
        for /f "delims=" %%f in ('dir /b /s /a-d "%localappdata%\Mozilla\Firefox\Profiles\*\cache2" 2^>nul') do (
            echo   %%~nxf
            set /a contador+=1
            if !contador! EQU 25 (
                echo   --- pausa breve ---
                ping -n 2 127.0.0.1 >nul
                set "contador=0"
            )
        )
        echo ---------------------------------------------------
        echo.
        echo Eliminando cache de Firefox...
        for /d %%p in ("%localappdata%\Mozilla\Firefox\Profiles\*") do (
            if exist "%%p\cache2" (
                del /f /s /q "%%p\cache2\*.*" >nul 2>&1
                for /d %%i in ("%%p\cache2\*") do rd /s /q "%%i" >nul 2>&1
            )
        )
        for /f %%c in ('dir /b /s /a-d "%localappdata%\Mozilla\Firefox\Profiles\*\cache2" 2^>nul ^| find /c /v ""') do set "B6_FIREFOX_DESPUES=%%c"
        set /a "B6_FIREFOX_ELIM=!B6_FIREFOX_ANTES! - !B6_FIREFOX_DESPUES!"
        if !B6_FIREFOX_ELIM! LSS 0 set "B6_FIREFOX_ELIM=0"
        echo.
        echo [OK] Firefox: !B6_FIREFOX_ELIM! archivos eliminados de !B6_FIREFOX_ANTES! encontrados.
    ) else (
        echo [OMITIDO] Cache de Firefox conservada.
        set "B6_FIREFOX_ELIM=0"
    )
) else (
    echo [INFO] Mozilla Firefox no detectado o sin cache.
    set "B6_FIREFOX_ELIM=0"
)

echo.
echo ===================================================
echo [OK] SECCION 6 COMPLETADA
echo ===================================================
set /a "B6_TOTAL_ELIM=!B6_CHROME_ELIM! + !B6_EDGE_ELIM! + !B6_FIREFOX_ELIM!"
echo Total de archivos de cache eliminados en navegadores: !B6_TOTAL_ELIM!
echo ===================================================
echo.

:BLOQUE7
echo [BLOQUE 7] DESCARGAS DE WINDOWS UPDATE
echo ---------------------------------------------------
echo QUE HACE: Borra archivos de actualizaciones ya instaladas.
echo UBICACION: %windir%\SoftwareDistribution\Download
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
    set "B7_ARCH_ELIM=0"
    set "B7_CARP_ELIM=0"
    goto :BLOQUE8
)

echo.
echo ---------------------------------------------------
echo Iniciando escaneo en: %windir%\SoftwareDistribution\Download
echo Esto puede tardar unos segundos...
echo ---------------------------------------------------
echo.

:: Conteo previo
for /f %%c in ('dir /b /s /a-d "%windir%\SoftwareDistribution\Download" 2^>nul ^| find /c /v ""') do set "B7_ARCH_ANTES=%%c"
for /f %%c in ('dir /b /s /ad "%windir%\SoftwareDistribution\Download" 2^>nul ^| find /c /v ""') do set "B7_CARP_ANTES=%%c"

echo Archivos encontrados: !B7_ARCH_ANTES!
echo Subcarpetas encontradas: !B7_CARP_ANTES!
echo.

:: Listado completo paginado (pausa cada 25 archivos)
echo ---------------------------------------------------
echo Listado de archivos en Windows Update:
echo ---------------------------------------------------
set "contador=0"

for /r "%windir%\SoftwareDistribution\Download" %%f in (*.*) do (
    echo   %%~nxf
    set /a contador+=1
    if !contador! EQU 25 (
        echo   --- pausa breve ---
        ping -n 2 127.0.0.1 >nul
        set "contador=0"
    )
)
echo ---------------------------------------------------
echo.

echo Eliminando descargas de Windows Update...
del /f /s /q "%windir%\SoftwareDistribution\Download\*.*" >nul 2>&1
for /d %%i in ("%windir%\SoftwareDistribution\Download\*") do rd /s /q "%%i" >nul 2>&1

:: Conteo posterior
for /f %%c in ('dir /b /s /a-d "%windir%\SoftwareDistribution\Download" 2^>nul ^| find /c /v ""') do set "B7_ARCH_DESPUES=%%c"
for /f %%c in ('dir /b /s /ad "%windir%\SoftwareDistribution\Download" 2^>nul ^| find /c /v ""') do set "B7_CARP_DESPUES=%%c"

set /a "B7_ARCH_ELIM=!B7_ARCH_ANTES! - !B7_ARCH_DESPUES!"
set /a "B7_CARP_ELIM=!B7_CARP_ANTES! - !B7_CARP_DESPUES!"
if !B7_ARCH_ELIM! LSS 0 set "B7_ARCH_ELIM=0"
if !B7_CARP_ELIM! LSS 0 set "B7_CARP_ELIM=0"

echo.
echo ===================================================
echo [OK] SECCION 7 COMPLETADA
echo ===================================================
echo Archivos eliminados: !B7_ARCH_ELIM! de !B7_ARCH_ANTES! encontrados
echo Carpetas eliminadas: !B7_CARP_ELIM! de !B7_CARP_ANTES! encontradas
echo ===================================================
echo.

:BLOQUE8
echo.
echo ===================================================
echo    RESUMEN FINAL DE LA LIMPIEZA
echo ===================================================
echo.
echo Calculando espacio liberado en disco...
echo.

set "LIBRE_INICIAL_SAFE=%LIBRE_INICIAL%"
if not defined LIBRE_INICIAL_SAFE set "LIBRE_INICIAL_SAFE=0"

for /f "usebackq delims=" %%a in (`powershell -NoProfile -Command "$i = [double]$env:LIBRE_INICIAL_SAFE; $d = [math]::Round([math]::Abs((Get-PSDrive C).Free/1GB - $i),2); $d" 2^>nul`) do set "DIFERENCIA=%%a"

if not defined DIFERENCIA set "DIFERENCIA=0"

echo Espacio libre inicial: %LIBRE_INICIAL_SAFE% GB
echo Espacio liberado (aprox.): %DIFERENCIA% GB

echo.
echo ---------------------------------------------------
echo    DESGLOSE POR SECCION
echo ---------------------------------------------------
echo [Bloque 1] Temporales usuario  : !B1_ARCH_ELIM! archivos, !B1_CARP_ELIM! carpetas
echo [Bloque 2] Temporales sistema  : !B2_ARCH_ELIM! archivos, !B2_CARP_ELIM! carpetas
echo [Bloque 3] Papelera reciclaje  : !B3_ARCH_ELIM! archivos
echo [Bloque 4] Descargas           : !B4_ARCH_ELIM! archivos, !B4_CARP_ELIM! carpetas
echo [Bloque 5] Cache DNS           : Proceso en memoria (sin archivos)
echo [Bloque 6] Cache navegadores   : !B6_TOTAL_ELIM! archivos (Chrome: !B6_CHROME_ELIM!, Edge: !B6_EDGE_ELIM!, Firefox: !B6_FIREFOX_ELIM!)
echo [Bloque 7] Windows Update      : !B7_ARCH_ELIM! archivos, !B7_CARP_ELIM! carpetas
echo.

set /a "TOTAL_ARCH_ELIM=!B1_ARCH_ELIM! + !B2_ARCH_ELIM! + !B3_ARCH_ELIM! + !B4_ARCH_ELIM! + !B6_TOTAL_ELIM! + !B7_ARCH_ELIM!"
set /a "TOTAL_CARP_ELIM=!B1_CARP_ELIM! + !B2_CARP_ELIM! + !B4_CARP_ELIM! + !B7_CARP_ELIM!"

echo ---------------------------------------------------
echo  TOTAL
echo ---------------------------------------------------
echo Archivos eliminados en total: !TOTAL_ARCH_ELIM!
echo Carpetas eliminadas en total: !TOTAL_CARP_ELIM!
echo ---------------------------------------------------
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
echo ===================================================
echo    Presiona cualquier tecla para cerrar esta ventana...
echo ===================================================
pause
exit /b