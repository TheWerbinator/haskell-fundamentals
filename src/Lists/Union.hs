module Lists.Union (union) where

-- | Set-union over lists, preserving the order of first appearance.
--
-- Elements of @xs@ come first in their original order; then elements
-- of @ys@ that did not already appear in @xs@, in order. Matches the
-- semantics of @Data.List.union@ but spelled out inline.
--
-- > union [1,2,3] [2,3,4,5] == [1,2,3,4,5]
union :: Eq a => [a] -> [a] -> [a]
union xs ys = xs ++ go ys xs
  where
    go []     _     = []
    go (y:rest) seen
      | y `elem` seen = go rest seen
      | otherwise     = y : go rest (y : seen)
