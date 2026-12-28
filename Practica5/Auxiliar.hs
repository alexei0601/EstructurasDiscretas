module Auxiliar where

{- Funcion: moverIzquierda

Descripcion: Toma una lista y traslada su primer elemento al final.

Uso:
moverIzquierda [1, 2, 3] -> [2, 3, 1]
-}

moverIzquierda :: [Int] -> [Int]

moverIzquierda [] = []
moverIzquierda (x:xs) = xs ++ [x]


{- Funcion: moverDerecha

Descripcion: Toma una lista y traslada su ultimo elemento al principio,
conservando el orden de los elementos restantes.

Uso:
moverDerecha [1, 2, 3, 4, 5] -> [5, 1, 2, 3, 4]
-}

moverDerecha :: [Int] -> [Int]

moverDerecha [] = []
moverDerecha [x] = [x]
moverDerecha (x:xs) = ultimoElemento xs : x : quitarUltimo xs

{- Funcion: ultimoElemento

Descripcion: Toma una lista y devuelve su ultimo elemento.

Uso:
ultimoElemento [1, 2, 3, 4] -> 4
-}

ultimoElemento :: [Int] -> Int

ultimoElemento [x] = x
ultimoElemento (x:xs) = ultimoElemento xs


{- Funcion: quitarUltimo

Descripcion: Toma una lista y devuelve otra lista sin su ultimo elemento.

Uso:
quitarUltimo [1, 2, 3, 4] -> [1, 2, 3]
-}

quitarUltimo :: [Int] -> [Int]

quitarUltimo [] = []
quitarUltimo [x] = []
quitarUltimo (x:xs) = x : quitarUltimo xs
