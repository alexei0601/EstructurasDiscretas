-- Práctica 06: Árboles Binarios
-- Fernando Alexei Santillan Rodriguez

module Practica6 where

import Auxiliar

data Arbol a = Vacio | AB a (Arbol a) (Arbol a) deriving (Eq, Ord, Show)

{- (1) Funcion: nVacios
Descripcion: Recibe un arbol binario y devuelve la cantidad de nodos vacios
Uso:
nVacios (( AB 4 ( Vacio ) ( AB 3 Vacio Vacio ) ) ) -> 3
-}

nVacios :: Arbol a -> Int

nVacios Vacio = 1
nVacios (AB x izq der) = nVacios izq + nVacios der
