{-# LANGUAGE ScopedTypeVariables #-}
module Lists.UnionSpec (spec) where

import qualified Data.List as L
import           Lists.Union (union)
import           Test.Hspec
import           Test.QuickCheck

spec :: Spec
spec = describe "union" $ do
  it "matches the canonical example" $
    union [1, 2, 3 :: Int] [2, 3, 4, 5] `shouldBe` [1, 2, 3, 4, 5]

  it "is left-biased on order" $
    union [3, 1, 2 :: Int] [2, 4] `shouldBe` [3, 1, 2, 4]

  it "behaves like Data.List.union on arbitrary input" $ property $
    \(xs :: [Int]) (ys :: [Int]) -> union xs ys == L.union xs ys
