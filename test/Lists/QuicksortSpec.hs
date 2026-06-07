{-# LANGUAGE ScopedTypeVariables #-}
module Lists.QuicksortSpec (spec) where

import Data.List        (sort)
import Lists.Quicksort  (quicksort)
import Test.Hspec
import Test.QuickCheck

spec :: Spec
spec = describe "quicksort" $ do
  it "sorts a small list" $
    quicksort [2, 1, 3, 0 :: Int] `shouldBe` [0, 1, 2, 3]

  it "agrees with Data.List.sort on arbitrary input" $ property $
    \(xs :: [Int]) -> quicksort xs == sort xs

  it "is idempotent" $ property $
    \(xs :: [Int]) -> quicksort (quicksort xs) == quicksort xs
