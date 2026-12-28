-- Práctica 05: Listas por Recursión
-- Fernando Alexei Santillan Rodriguez
module Practica5 where

import Data.Char
import Auxiliar

{- (1) Funcion: hollerBack

Descripcion: Toma una cadena en minúsculas y la devuelve en mayúsculas.

Uso:
hollerBack haskell -> HASKELL
-}

hollerBack :: String -> String

hollerBack "" = ""
hollerBack (x:xs) = toUpper(x):hollerBack(xs)

{- (2) Funcion: decimal_binario

Descripcion: Toma un entero y devuelve una lista de enteros con la notacion binaria del numero

Uso:
decimal_binario 10 -> [1, 0, 1, 0]
-}

decimal_binario :: Int -> [Int]

decimal_binario 0 = [0]
decimal_binario 1 = [1]
decimal_binario x = decimal_binario(div x 2) ++ [(mod x 2)]

{- (3) Funcion: replica

Descripcion: Toma un entero x y un entero n y devuelve una lista que consta de
n apariciones de x.

Uso:
replica 2 5 -> [2, 2, 2, 2, 2]
-}

replica :: Int -> Int -> [Int]

replica x 0 = []
replica x n = x : replica x (n - 1)

{- (4) Funcion: recuperaElemento

Descripcion: Toma una lista y devuelve el elemento del índice especificado en la lista.

Uso:
recuperaElemento [2 ,4 ,6] 1 -> 4
-}

recuperaElemento :: [Int] -> Int -> Int

recuperaElemento [] n = error "Indice fuera de rango o la lista esta vacia"
recuperaElemento (x:xs) 0 = x
recuperaElemento (x:xs) n = recuperaElemento xs (n - 1)

{- (5) Funcion: rota

Descripcion: Toma una lista y traslada el primer elemento de una lista xs al final.
Se repite esta acción n veces usando la lista resultante en cada paso.

Uso:
rota [1 ,2 ,3 ,4 ,5] 2 -> [3 ,4 ,5 ,1 ,2]
-}

rota :: [Int] -> Int -> [Int]

rota [] n = []
rota (x:xs) 0 = x:xs
rota xs n
  | n > 0 = rota (moverIzquierda xs) (n - 1)
  | otherwise = rota (moverDerecha xs) (n + 1)

{- (6) Funcion: extranio

Descripcion: Dado un entero positivo regresa una lista de elementos del mis-
mo tipo aplicando el siguiente algoritmo:

Algoritmo extranio

Toma como entrada un entero positivo N. Si N es par, el algoritmo lo divide
sobre dos, y si N es impar, el algoritmo lo multiplica por tres y agrega uno. El
algoritmo repite esto, hasta que N es uno.

Uso:
extranio 13 -> [13 ,40 ,20 ,10 ,5 ,16 ,8 ,4 ,2 ,1]
-}

extranio :: Int -> [Int]

extranio 1 = [1]
extranio n = if (mod n 2) == 0
  then n:(extranio (div n 2))
  else n:(extranio (n * 3 + 1))
