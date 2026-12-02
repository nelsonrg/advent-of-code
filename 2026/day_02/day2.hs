import Data.List (elemIndex, maximumBy, nub, permutations)
import Data.Maybe (mapMaybe)
import Data.Ord (comparing)

indicesOf :: Eq a => [a] -> [a] -> [Int]
indicesOf ref = mapMaybe (`elemIndex` ref)

adjacentDifference :: Num a => [a] -> [a]
adjacentDifference xs = zipWith (-) (drop 1 xs) xs

repeatByFrequency :: String -> String -> String
repeatByFrequency program = concatMap (\c -> replicate (length (filter (== c) program)) c)

part1 :: String -> Int
part1 = foldl (+) 0
  .map (\x -> if x <= 0 then x + 6 else x)
  . adjacentDifference
  . (0:)
  . indicesOf "roygbv"

part2 :: String -> Int
part2 = part1 . (furthest <*> bestOrder)
  where
    bestOrder = maximumBy (comparing part1) . permutations . nub
    furthest = repeatByFrequency

main :: IO ()
main = do
  program <- readFile "input.txt"
  putStr "Part 1: " >> print (part1 program)
  putStr "Part 2: " >> print (part2 program)
