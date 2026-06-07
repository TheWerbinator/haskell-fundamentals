module Lists.Quicksort (quicksort) where

-- | Classic Haskell quicksort. Reads like its informal description —
-- "the sort of an empty list is empty; otherwise, pivot on the head,
-- recurse on what's smaller, append the head, recurse on what's
-- larger." Not in-place; not the fastest sort; the canonical example
-- of pattern matching plus list comprehensions for newcomers reading
-- Haskell.
--
-- Production code should use 'Data.List.sort' (smooth merge sort,
-- O(n log n), stable, lives in @containers@-adjacent territory).
quicksort :: Ord a => [a] -> [a]
quicksort []     = []
quicksort (x:xs) = quicksort smaller ++ [x] ++ quicksort larger
  where
    smaller = [a | a <- xs, a <= x]
    larger  = [b | b <- xs, b >  x]
