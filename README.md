# Proyecto 3. Detector de cambios en archivos con SHA-256

## Descripción del proyecto

Aplicación desarrollada en Java que permite calcular, almacenar y comparar huellas digitales SHA-256 para comprobar la integridad de archivos digitales.

El programa cuenta con una interfaz gráfica desarrollada mediante Java Swing y permite detectar modificaciones en archivos mediante la comparación de sus huellas digitales.

## Objetivo general

Desarrollar una herramienta que permita verificar la integridad de archivos digitales mediante la implementación del algoritmo criptográfico SHA-256.

## Características principales

- Generación de huellas digitales SHA-256.
- Verificación de integridad de archivos.
- Almacenamiento de referencias en un manifiesto.
- Historial de verificaciones.
- Procesamiento de archivos mediante bloques de 8192 bytes.
- Detección de identificadores duplicados.
- Procesamiento de archivos pequeños, grandes y vacíos.
- Interfaz gráfica mediante Java Swing.
- Información sobre criptografía y seguridad.
- Funcionamiento local sin conexión a Internet.

## Tecnologías utilizadas

- Lenguaje de programación Java.
- Java Swing.
- MessageDigest.
- Algoritmo SHA-256.
- Visual Studio Code.
- Windows PowerShell.
- GitHub.

## Requisitos del sistema

- Java 8 o posterior para ejecutar el programa.
- JDK para compilar el código fuente.
- Sistema operativo Windows para utilizar Ejecutar.bat.

Entorno utilizado durante las pruebas:

- Windows.
- Eclipse Temurin JDK 21.
- Visual Studio Code.
- Compilación con compatibilidad para Java 8.

La ejecución directa en Java 8 queda pendiente de comprobación.

## Estructura del proyecto

| Archivo | Función |
|---|---|
| App.java | Administración de la interfaz gráfica y operaciones del programa. |
| CalculadorSHA256.java | Cálculo de huellas digitales SHA-256. |
| GestorManifiesto.java | Almacenamiento y consulta de referencias. |
| Historial.java | Registro de las verificaciones realizadas. |
| DetectorSHA256.jar | Archivo ejecutable de la aplicación. |
| Ejecutar.bat | Inicio de la aplicación desde Windows. |

## Compilación del código fuente

Abrir Windows PowerShell dentro de la carpeta principal del proyecto.

Crear una carpeta para almacenar las clases compiladas:

```powershell
New-Item -ItemType Directory -Path build8 -Force
```

Compilar con compatibilidad para Java 8 utilizando JDK 9 o posterior:

```powershell
javac --release 8 -encoding UTF-8 -d build8 (Get-ChildItem .\src\*.java).FullName
```

Si se utiliza directamente JDK 8, ejecutar en su lugar:

```powershell
javac -encoding UTF-8 -d build8 (Get-ChildItem .\src\*.java).FullName
```

Generar el archivo ejecutable JAR:

```powershell
jar cfe DetectorSHA256.jar App -C build8 .
```

## Instrucciones de ejecución

### Opción 1. Mediante PowerShell

Desde la carpeta principal del proyecto, ejecutar:

```powershell
java -jar .\DetectorSHA256.jar
```

### Opción 2. Mediante el archivo BAT

1. Abrir la carpeta del proyecto.
2. Localizar el archivo Ejecutar.bat.
3. Hacer doble clic sobre el archivo.
4. Esperar a que aparezca la interfaz gráfica.

## Funcionamiento del programa

La interfaz principal cuenta con seis opciones:

1. Generar huella.
2. Verificar archivo.
3. Ver manifiesto.
4. Ver historial.
5. Información.
6. Salir.

Para verificar un archivo, primero se debe generar y almacenar su huella digital mediante un identificador. Posteriormente, se selecciona la referencia registrada y el archivo que se desea comprobar.

Si ambas huellas coinciden, el programa indica que no se detectaron modificaciones. Si son diferentes, muestra una advertencia de cambio detectado.

## Pruebas y resultados

| Prueba | Resultado esperado | Resultado obtenido |
|---|---|---|
| Generar huella de un archivo pequeño | Obtener 64 caracteres hexadecimales | Correcto |
| Verificar un archivo original | Archivo íntegro | Correcto |
| Verificar una copia modificada | Cambio detectado | Correcto |
| Procesar un archivo de 100 MiB | Generar una huella válida | Correcto |
| Validación con PowerShell | Coincidencia de huellas | Correcto |
| Verificar un archivo renombrado | Archivo íntegro | Correcto |
| Registrar un identificador duplicado | Mostrar advertencia | Correcto |
| Procesar un archivo vacío | Generar una huella válida | Correcto |

## Fundamentos criptográficos

SHA-256 es una función hash criptográfica que genera un resumen de 256 bits, representado mediante 64 caracteres hexadecimales.

Una pequeña modificación en los datos normalmente produce una huella digital muy diferente. Esta característica se relaciona con el efecto avalancha.

El cálculo depende del contenido del archivo y no de su nombre o ubicación.

## Limitaciones y riesgos

- SHA-256 no cifra ni oculta la información.
- El programa no impide que los archivos sean modificados.
- Una función hash por sí sola no garantiza la autenticidad.
- La verificación depende de que el manifiesto sea confiable.
- Si se modifica tanto el archivo como su referencia, la comparación no permite demostrar su autenticidad.
- El programa no supervisa modificaciones de manera automática o continua.

El manifiesto y el historial son archivos locales generados durante el funcionamiento de la aplicación.

## Evidencias y documentación

Las evidencias corresponden a las pruebas reales realizadas durante el desarrollo del programa.

La documentación complementaria incluye las aportaciones individuales de los integrantes y la bitácora del uso de inteligencia artificial.

## Contexto académico

- Materia: Criptografía.
- Proyecto 3: Detector de cambios en archivos con SHA-256.
- Año: 2026.

## Referencias

- NIST. Secure Hash Standard (FIPS 180-4).
  https://csrc.nist.gov/pubs/fips/180-4/upd1/final

- Oracle. Documentación de Java MessageDigest.
  https://docs.oracle.com/javase/8/docs/api/java/security/MessageDigest.html

- GitHub Docs.
  https://docs.github.com/es/

- OpenAI. ChatGPT, herramienta de apoyo para la comprensión de conceptos, orientación técnica y revisión de documentación.
