everyNth :: Int -> String -> String
everyNth _ [] = []
everyNth n (x:xs) = x : everyNth n (drop (n - 1) xs)


allEqual :: Eq a => [a] -> Bool
allEqual []     = True
allEqual (x:xs) = all (== x) xs


validCycle :: Int -> String -> Bool
validCycle n seq = all (\offset -> allEqual
                         $ filter (/= '?')
                         (everyNth n (drop offset seq))) [0 .. n - 1]


minCycle :: String -> Int
minCycle seq = (+ 1) . length
  . takeWhile (not . (\n -> validCycle n seq))
  $ [1 .. length seq]


main :: IO()
main = do
  contents <- readFile "input.txt"
  let seqs = words contents
  putStr "Part 1: " >> print (sum (map minCycle seqs))
  putStr "Part 1: " >> print (minCycle $ concat seqs)
