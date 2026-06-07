module Numeric.Factors
  ( factors
  , perfects
  ) where

-- | Divisors of @n@ in ascending order. List comprehension is the
-- declarative form — "every x from 1..n that divides n evenly".
factors :: Int -> [Int]
factors n = [x | x <- [1 .. n], n `mod` x == 0]

-- | Perfect numbers up to @n@. A number is perfect when the sum of its
-- proper divisors equals itself (proper = excluding @n@ from its own
-- factor list).
--
-- The classic definition checks @sum (properDivisors n) == n@, equivalent
-- to @sum (factors n) - n == n@.
perfects :: Int -> [Int]
perfects n = [x | x <- [1 .. n], sum (factors x) - x == x]
