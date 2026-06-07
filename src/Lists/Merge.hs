module Lists.Merge (merge) where

-- | Merge two sorted lists into one sorted list. Stable: when two
-- elements compare equal, the one from the left list comes first.
--
-- > merge [1,3,5] [2,4,6] == [1,2,3,4,5,6]
merge :: Ord a => [a] -> [a] -> [a]
merge xs     []     = xs
merge []     ys     = ys
merge (x:xs) (y:ys)
  | x <= y    = x : merge xs     (y:ys)
  | otherwise = y : merge (x:xs) ys
