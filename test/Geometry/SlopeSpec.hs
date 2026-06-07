module Geometry.SlopeSpec (spec) where

import Geometry.Slope (slope)
import Test.Hspec

spec :: Spec
spec = describe "slope" $ do
  it "computes a finite slope" $
    slope (1, 2) (5, 4 :: Double) `shouldBe` Just 0.5

  it "returns Nothing for vertical lines" $
    slope (3, 1) (3, 7 :: Double) `shouldBe` Nothing

  it "is symmetric in sign when endpoints swap" $ do
    let Just s1 = slope (0, 0 :: Double) (2, 4)
        Just s2 = slope (2, 4) (0, 0 :: Double)
    s1 `shouldBe` s2  -- (4-0)/(2-0) == (0-4)/(0-2)
