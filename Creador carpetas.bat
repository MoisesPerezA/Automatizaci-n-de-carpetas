@echo off
echo se empieza a crrear carpetas
chcp 65001 >nul

REM Se crea archivo temporal
(

REM Aqui debajo de este espacio pega todos los nombres



)> nombres_temp.txt

REM se crean las carpetas
for /f "usebackq delims=" %%f in  ("nombres_temp.txt") do (

	mkdir "%%f"
	timeout /t 1 /nobreak >nul
)

REM se elimina archivo temporal
del nombres_temp.txt

echo Carpetas creadas correctamente

pause
