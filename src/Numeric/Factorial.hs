module Numeric.Factorial (factorial) where

-- | Standard recursive factorial. 'Integer' (not 'Int') so the result
-- doesn't silently overflow past 'maxBound'.
factorial :: Integer -> Integer
factorial n
  | n < 0     = error "factorial: negative input"
  | n == 0    = 1
  | otherwise = n * factorial (n - 1)
