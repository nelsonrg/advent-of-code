import qualified Data.Map.Strict as Map
import Data.List (sortOn)
import Data.Ord (Down(..))

frequencies :: Ord a => [a] -> Map.Map a Int
frequencies xs = Map.fromListWith (+) [(x, 1) | x <- xs]

part_1 :: ([Int]) -> Int
part_1 = foldl' (*) 1
  . map fst
  . take 3
  . sortOn (Down . snd)
  . Map.toList
  . frequencies

part_2 :: ([Int]) -> Int
part_2 = foldl' (*) 1
  . map fst
  . take 3
  . sortOn snd
  . Map.toList
  . frequencies

main :: IO ()
main = do
  contents <- readFile "input.txt"
  let ids = map read (words contents) :: [Int]
  putStr "Part 1: " >> print (part_1 ids)
  putStr "Part 2: " >> print (part_2 ids)
