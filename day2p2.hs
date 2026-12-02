import MyExtra

main :: IO ()
main = do
    [filename] <- getArgs
    text <- readFile filename
    let input = dropEnd 1 text
    print (solve input)

dist :: Char -> Char -> Int
dist current search = succ $ elemIndex' search $ after current "roygbvroygbv"

totalDist :: String -> Int
totalDist = sum . mapAdjacent dist . ('r':)

solve :: String -> Int
--solve input = maximum distances
--    where
--        sorted_by p = sortOn (c elemIndex' p) input
--        inputs = map sorted_by $ permutations "roygbv"
--        distances = map totalDist inputs
solve input = maximum [totalDist $ sortOn (c elemIndex' p) input | p <- permutations "roygbv"]

