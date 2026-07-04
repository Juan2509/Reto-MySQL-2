# Reto #1 - Funciones en MySQL

## Descripción

En este reto se creó una función en MySQL llamada `ClasificarDesempeno`, la cual permite clasificar el desempeño académico de un estudiante según el promedio de sus notas.

La función recibe el ID del estudiante, consulta las calificaciones registradas en la tabla `notas`, calcula el promedio y devuelve una clasificación de acuerdo con los criterios establecidos.

## Clasificación

* Promedio menor a **3.0** → **Bajo**
* Promedio entre **3.0 y 4.0** → **Aceptable**
* Promedio mayor a **4.0** → **Sobresaliente**

## Contenido

Este proyecto incluye:

* Creación de la base de datos.
* Creación de la tabla `notas`.
* Inserción de datos de prueba.
* Creación de la función `ClasificarDesempeno`.
* Consulta para comprobar el funcionamiento de la función.

## Objetivo

El objetivo de este ejercicio fue aprender a crear funciones personalizadas en MySQL, utilizar variables, calcular promedios con `AVG()` y aplicar estructuras condicionales para devolver un resultado según los datos obtenidos.
