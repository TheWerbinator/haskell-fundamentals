module Geometry.Slope (slope) where

-- | Slope of the line through two points. Vertical lines (equal x) have
-- no defined slope — returned as 'Nothing' rather than throwing, so
-- callers handle the partial case in the type rather than at runtime.
--
-- > slope (1, 2) (5, 4) == Just 0.5
-- > slope (3, 1) (3, 7) == Nothing
slope :: (Fractional a, Eq a) => (a, a) -> (a, a) -> Maybe a
slope (x1, y1) (x2, y2)
  | x1 == x2  = Nothing
  | otherwise = Just ((y2 - y1) / (x2 - x1))
