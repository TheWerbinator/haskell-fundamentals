module Numeric.FactorialSpec (spec) where

import Control.Exception (evaluate)
import Numeric.Factorial (factorial)
import Test.Hspec

spec :: Spec
spec = describe "factorial" $ do
  it "agrees with the closed-form definition for small n" $ do
    factorial 0 `shouldBe` 1
    factorial 1 `shouldBe` 1
    factorial 5 `shouldBe` 120
    factorial 10 `shouldBe` 3628800

  it "handles arbitrarily large input without overflow (Integer, not Int)" $
    factorial 30 `shouldBe` 265252859812191058636308480000000

  it "errors on negative input" $
    evaluate (factorial (-1)) `shouldThrow` anyErrorCall
