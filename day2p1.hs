import System.Environment (getArgs)
-- std:
import Data.List
import Data.Char
import Data.Maybe
import Data.Function
import Data.Ord
import Control.Monad
import Control.Arrow
import Debug.Trace -- for traceShowId
--
import Data.List.Extra -- for dropEnd

main :: IO ()
main = do
    [filename] <- getArgs
    text <- readFile filename
    let input = dropEnd 1 text
    print (solve input)

work :: Char -> Char -> Int
work current search = succ $ fromJust $ elemIndex search $ tail $ dropWhile (/= current) "roygbvroygbv"
-- roygbv

solve :: String -> Int
solve input = fst $ foldl (\(n, prev) el -> (n + work prev el, el) ) (0, 'r') input

