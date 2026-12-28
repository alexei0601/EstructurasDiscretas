# Práctica 05: Listas por Recursión

## Objetivo

El objetivo de la practica es implementar diversas funciones sobre listas mediante recursividad, para realizar operaciones como la conversion de cadenas, la representacion de numeros en binario, la replicacion de elementos, la recuperacion de valores por indice, la rotacion de listas y la simulacion de un algoritmo numerico. Asimismo, se busca comprender los conceptos de recursion de cola, mediante la implementacion y verificacion de las funciones utilizando pruebas unitarias con HUnit.

## Tiempo requerido
Cuatro horas.

## Ejercicio favorito.

Mi ejercicio favorito fue la funcion `decimal_binario`.

## Preguntas.

### ¿Qué es la Recursión de cola (tail recursion)? 

La recursion de cola consiste en diseñar funciones recursivas donde la llamada recursiva sea la ultima operacion con el fin de evirtar mantener operaciones pendientes entre llamadas.

### Cuál es la relación entre las funciones de orden superior foldr y foldl con este tipo de recursión?
1
Las funciones foldr y foldl se relacionan con la recursion de cola porque ambas permiten recorrer y reducir listas mediante aplicaciones sucesivas de una funcion. Sin embargo, foldr generalmente no utiliza recursion de cola, ya que necesita completar las operaciones pendientes despues de procesar los elementos restantes. En cambio, foldl utiliza un acumulador que se actualiza en cada iteracion y cuya llamada recursiva es la ultima operacion, por lo que sigue el principio de la recursion de cola.
