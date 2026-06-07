{-# LANGUAGE ScopedTypeVariables #-}
module Lists.MergeSpec (spec) where

import Data.List       (sort)
import Lists.Merge     (merge)
import Test.Hspec
import Test.QuickCheck

spec :: Spec
spec = describe "merge" $ do
  it "interleaves two sorted lists" $
    merge [1, 3, 5 :: Int] [2, 4, 6] `shouldBe` [1, 2, 3, 4, 5, 6]

  it "with an empty list is the other list" $ do
    merge ([] :: [Int]) [1, 2, 3] `shouldBe` [1, 2, 3]
    merge [1, 2, 3 :: Int] [] `shouldBe` [1, 2, 3]

  it "of two sorted lists yields a sorted list" $ property $
    \(xs :: [Int]) (ys :: [Int]) -> merge (sort xs) (sort ys) == sort (xs ++ ys)
