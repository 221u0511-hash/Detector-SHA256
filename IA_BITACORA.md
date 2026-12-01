# Bitácora del uso de inteligencia artificial

## Proyecto 3. Detector de cambios en archivos con SHA-256

Materia: Criptografía  
Año: 2026

## Introducción

Durante el desarrollo del proyecto se utilizó ChatGPT como herramienta de apoyo para comprender conceptos, resolver problemas técnicos, realizar pruebas y organizar la documentación del programa.

La información proporcionada por la inteligencia artificial fue comprobada mediante la ejecución del programa, la revisión de resultados y el uso de herramientas de validación independientes.

## Registro 1. Modificación de un archivo de prueba

- Fecha: 28/11/2026.
- Herramienta: ChatGPT.
- Consulta: ¿Cómo resolver el error del Bloc de notas al intentar abrir el archivo de prueba?
- Resumen de la respuesta: Se recomendó utilizar la ruta completa del archivo para localizarlo correctamente y modificar únicamente la copia.
- Verificación: Se comprobó la apertura del archivo Copia.txt y se modificó su contenido.
- Decisión tomada: Conservar el archivo original y realizar las modificaciones exclusivamente en la copia.
- Aprendizaje: Comprendí la importancia de utilizar rutas correctas y conservar una referencia original para verificar la integridad.

## Registro 2. Procesamiento de archivos grandes

- Fecha: 28/11/2026.
- Herramienta: ChatGPT.
- Consulta: ¿Por qué aparece una advertencia de referencia duplicada al generar la huella de un archivo grande?
- Resumen de la respuesta: Se explicó que el programa evita sobrescribir identificadores previamente registrados.
- Verificación: Se comprobó la advertencia y posteriormente se generó una huella para un archivo binario de 100 MiB utilizando otro identificador.
- Decisión tomada: Conservar la validación de identificadores duplicados y utilizar una referencia diferente.
- Aprendizaje: Comprendí la importancia de proteger las huellas originales almacenadas en el manifiesto.

## Registro 3. Validación independiente del algoritmo SHA-256

- Fecha: 28/11/2026.
- Herramienta: ChatGPT.
- Consulta: ¿Cómo comprobar correctamente la huella SHA-256 mediante PowerShell?
- Resumen de la respuesta: Se explicó el funcionamiento del comando Get-FileHash y la diferencia entre una instrucción ejecutable y una huella digital.
- Verificación: Se calculó la huella del archivo binario mediante PowerShell y se comparó con la obtenida en Java.
- Decisión tomada: Incorporar la comparación como evidencia de validación independiente.
- Aprendizaje: Comprendí que los resultados de una implementación criptográfica pueden comprobarse mediante herramientas externas.

## Registro 4. Verificación de archivos renombrados

- Fecha: 28/11/2026.
- Herramienta: ChatGPT.
- Consulta: ¿Cómo verificar un archivo renombrado sin abrirlo en el Bloc de notas?
- Resumen de la respuesta: Se proporcionaron instrucciones para copiar el archivo a otra ubicación y seleccionarlo desde la interfaz del detector.
- Verificación: Se comparó la huella de ArchivoRenombrado.bin con la referencia almacenada en el manifiesto.
- Decisión tomada: Incorporar una prueba de verificación independiente del nombre y ubicación del archivo.
- Aprendizaje: Comprendí que SHA-256 procesa el contenido del archivo y no su nombre o dirección de almacenamiento.

## Registro 5. Procesamiento de un archivo vacío

- Fecha: 28/11/2026.
- Herramienta: ChatGPT.
- Consulta: ¿Cómo comprobar el funcionamiento del detector con un archivo de cero bytes?
- Resumen de la respuesta: Se explicó que SHA-256 permite generar una huella digital incluso cuando la entrada no contiene datos.
- Verificación: Se creó un archivo vacío mediante PowerShell y se calculó su huella utilizando el programa.
- Decisión tomada: Incorporar esta prueba como un caso límite dentro de las evidencias.
- Aprendizaje: Comprendí que las funciones hash pueden procesar entradas vacías y producir un resumen válido.

## Registro 6. Organización y publicación del proyecto

- Fecha: 30/11/2026.
- Herramienta: ChatGPT.
- Consulta: ¿Cómo crear y organizar un repositorio público en GitHub para publicar el proyecto?
- Resumen de la respuesta: Se proporcionaron instrucciones para crear el repositorio, publicar el código fuente, documentar el funcionamiento y configurar los archivos excluidos.
- Verificación: Se creó el repositorio público y se comprobó la publicación del código fuente, los archivos ejecutables y la documentación.
- Decisión tomada: Organizar los archivos necesarios y excluir registros locales y archivos de prueba innecesarios.
- Aprendizaje: Comprendí la función de GitHub, los commits, el archivo README.md y el archivo .gitignore.

## Reflexión sobre el uso de inteligencia artificial

La inteligencia artificial facilitó la comprensión de conceptos criptográficos y proporcionó orientación para resolver problemas durante el desarrollo y las pruebas del programa.

Sin embargo, las respuestas obtenidas necesitaron ser revisadas y comprobadas mediante la ejecución de instrucciones, la comparación de resultados y la observación del comportamiento de la aplicación.

El uso de esta herramienta permitió identificar errores y conocer diferentes alternativas de solución, fortaleciendo el aprendizaje sobre programación, criptografía, documentación y control de versiones.

La inteligencia artificial se utilizó como herramienta de apoyo, reconociendo su participación en el desarrollo y la documentación del proyecto.
