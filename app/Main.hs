module Main (main) where

import System.IO     (hFlush, stdout)
import System.Random (randomRIO)
import Text.Read     (readMaybe)

-- | Interactive number-guessing demo — a small IO action that exercises
-- 'randomRIO', tail recursion, and 'Maybe'-shaped input parsing. The
-- only executable shipped by the library; the rest is pure.
main :: IO ()
main = do
  target <- randomRIO (1 :: Int, 100)
  putStrLn "I'm thinking of a number between 1 and 100."
  loop target

loop :: Int -> IO ()
loop target = do
  putStr "Guess? "
  hFlush stdout
  raw <- getLine
  case readMaybe raw :: Maybe Int of
    Nothing -> do
      putStrLn "Not a number — try again."
      loop target
    Just guess
      | guess <  target -> putStrLn "Too low."  >> loop target
      | guess >  target -> putStrLn "Too high." >> loop target
      | otherwise       -> putStrLn "You win!"
