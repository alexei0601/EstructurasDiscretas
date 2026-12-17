-- Práctica 05: Listas por Recursión
-- Fernando Alexei Santillan Rodriguez
module Practica5 where

import Data.Char

{- (1) Funcion: hollerBack

Descripcion: Toma una cadena en minúsculas y la devuelve en mayúsculas.

Uso:
hollerBack haskell -> HASKELL
-}

hollerBack :: String -> String

hollerBack "" = ""
hollerBack (x:xs) = toUpper(x):hollerBack(xs)

{- (2) Funcion: decimalBinario

Descripcion: Toma un entero y devuelve una lista de enteros con la notacion binaria del numero

Uso:
decimalBinario 10 -> [1, 0, 1, 0]
-}

decimalBinario :: Int -> [Int]

decimalBinario 0 = [0]
decimalBinario 1 = [1]
decimalBinario x = decimalBinario(div x 2) ++ [(mod x 2)]

{- (3) Funcion: replica

Descripcion: Toma un entero x y un entero n y devuelve una lista que consta de
n apariciones de x.

Uso:
replica 2 5 -> [2, 2, 2, 2, 2]
-}

replica :: Int -> Int -> [Int]

replica 0 n = []
replica x n = (x):(replica (n - 1) x)

{- (4) Funcion: recuperaElemento

Descripcion: Toma una lista y devuelve el elemento del índice especificado en la lista.

Uso:
recupera [2 ,4 ,6] 1 -> 4
-}

recuperaElemento :: [Int] -> Int -> Int

recuperaElemento [] n = error "Indice fuera de rango o la lista esta vacia"
recuperaElemento (x:xs) 0 = x
recuperaElemento (x:xs) n = recuperaElemento xs (n - 1)

rota :: [Int] -> Int -> [Int]

rota [] n = []
rota (x:xs) 0 = x:xs
rota (x:xs) n = rota (xs ++ [x]) (n - 1)
