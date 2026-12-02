import MyExtra

main :: IO ()
main = do
    [filename] <- getArgs
    text <- readFile filename
    let input = dropEnd 1 text
    print (solve input)

dist :: Char -> Char -> Int
dist current search = succ $ elemIndex' search $ after current "roygbvroygbv"
-- roygbv

solve :: String -> Int
-- solve input = fst $ foldl (\(n, prev) el -> (n + dist prev el, el) ) (0, 'r') input
-- solve input = sum $ zipWith dist ('r':input) input
-- solve = sum . sigma (zipWith dist) ('r':)
solve = sum . mapAdjacent dist . ('r':)

