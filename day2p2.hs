import System.Environment (getArgs)
import Debug.Trace (traceShowId)
-- std:
import Data.List
-- import Data.Char
import Data.Maybe
-- import Data.Function
-- import Data.Ord
-- import Control.Monad
-- import Control.Arrow
--
import Data.List.Extra (dropEnd)

main :: IO ()
main = do
    [filename] <- getArgs
    text <- readFile filename
    let input = dropEnd 1 text
    print (solve input)

alwaysElemIndex :: Eq a => a -> [a] -> Int
alwaysElemIndex a b = fromMaybe (-1) $ elemIndex a b

elemIndexUnsafe :: Eq a => a -> [a] -> Int
elemIndexUnsafe a b = fromJust $ elemIndex a b

roygbv :: String
roygbv = "roygbv"

roygbvroygbv :: String
roygbvroygbv = roygbv ++ roygbv

dist :: Char -> Char -> Int
dist current search = succ $ elemIndexUnsafe search $ tail $ dropWhile (/= current) roygbvroygbv

totalDist :: String -> Int
totalDist input = fst $ foldl (\(n, prev) el -> (n + dist prev el, el) ) (0, 'r') input

solve :: String -> Int
solve input = maximum distances
    where
        -- flip elemIndexUnsafe roygbvroygbv
        sorted_by p = sortOn (\c -> elemIndexUnsafe c p) input
        inputs = map sorted_by $ permutations roygbv
        distances = map totalDist inputs

