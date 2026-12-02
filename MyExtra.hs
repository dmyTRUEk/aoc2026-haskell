module MyExtra
    ( module MyExtra
    -- reexports only whats imported here, list getArgs and traceShowId
    , module Debug.Trace
    , module System.Environment
    --
    -- , module Control.Arrow
    -- , module Control.Monad
    -- , module Data.Char
    -- , module Data.Function
    , module Data.List
    , module Data.Maybe
    -- , module Data.Ord
    --
    , module Data.List.Extra
    , module Data.List.HT
    , groupAdjacentBy
    --
    , module MyCombinators
    ) where

import Debug.Trace (traceShowId)
import System.Environment (getArgs)
-- std:
--import Control.Arrow
--import Control.Monad
--import Data.Char
--import Data.Function
import Data.List
import Data.Maybe
--import Data.Ord
-- libs:
import Data.List.Extra (dropEnd)
import Data.List.HT hiding (tails, partition, inits, groupBy, unzip, span, break, group)
import qualified Data.List.HT as HT (groupBy)
--
import MyCombinators



--alwaysElemIndex :: Eq a => a -> [a] -> Int
--alwaysElemIndex a b = fromMaybe (-1) $ elemIndex a b

elemIndex' :: Eq a => a -> [a] -> Int
elemIndex' a b = fromJust $ elemIndex a b


after :: Eq a => a -> [a] -> [a]
after x = tail . dropWhile (/= x)


--adjacent :: (a -> a -> b) -> [a] -> [b]
--adjacent f xs = zipWith f xs (tail xs)
-- mapAdjacent from utility-ht


groupAdjacentBy :: (a -> a -> Bool) -> [a] -> [[a]]
groupAdjacentBy = HT.groupBy

