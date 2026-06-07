module Numeric.FactorsSpec (spec) where

import Numeric.Factors (factors, perfects)
import Test.Hspec

spec :: Spec
spec = do
  describe "factors" $ do
    it "lists divisors in ascending order" $ do
      factors 12 `shouldBe` [1, 2, 3, 4, 6, 12]
      factors 15 `shouldBe` [1, 3, 5, 15]
    it "of a prime is [1, p]" $
      factors 13 `shouldBe` [1, 13]
    it "of 1 is [1]" $
      factors 1 `shouldBe` [1]

  describe "perfects" $ do
    it "finds the known small perfect numbers up to 500" $
      perfects 500 `shouldBe` [6, 28, 496]
    it "of 5 is empty (no perfect number below 6)" $
      perfects 5 `shouldBe` []
