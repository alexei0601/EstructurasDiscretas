-- Práctica 05: Listas por Recursión
-- Fernando Alexei Santillan Rodriguez

import Data.Char

{- (1) Funcion: hollerBack

Descripcion: Toma una cadena en minúsculas y la devuelve en mayúsculas.

Uso:
hollerBack haskell -> HASKELL
-}

hollerBack :: String -> String

hollerBack "" = ""
hollerBack (x:xs) = toUpper(x):hollerBack(xs)
