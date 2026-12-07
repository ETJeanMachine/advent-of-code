module Main (main) where

import System.Environment (getArgs)
import System.Exit (exitFailure)
import Text.Read (readMaybe)
import Input (fetchInput)

main :: IO ()
main = do
  args <- getArgs
  case args of
    [dayArg] ->
      case readMaybe dayArg :: Maybe Int of
        Just day -> runDay day
        Nothing -> do
          putStrLn ("not a number: " ++ dayArg)
          exitFailure
    _ -> do
      putStrLn "usage: aoc DAY"
      exitFailure

fetchedInput :: String -> IO ()
fetchedInput input = fetchInput

runDay :: Int -> IO ()
runDay day = putStrLn ("running day " ++ show day)
