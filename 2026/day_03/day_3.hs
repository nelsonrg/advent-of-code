import qualified Data.HashSet as HS
import Data.List (tails)


forestToTrees :: String -> HS.HashSet (Int, Int) 
forestToTrees forest = HS.fromList
  [ (x, y)
  | (y, row) <- zip [0..] (lines forest)
  , (x, char) <- zip [0..] row
  , char == '#'
  ]

countSquares :: HS.HashSet (Int, Int) -> (Int -> Int -> Bool) -> Int
countSquares trees isValidEdge = length
  [ ()
  | (p1 : rest) <- tails $ HS.toList trees
  , p2 <- rest
  -- always go right and down
  , let ((x1, y1), (x2, y2)) = if swap p1 < swap p2 then (p1, p2) else (p2, p1)
  , let dx = x2 - x1
        dy = y2 - y1
  , isValidEdge dx dy
  , HS.member (x1 - dy, y1 + dx) trees
  , HS.member (x2 - dy, y2 + dx) trees
  ]
  where
    swap (a, b) = (b, a)

main :: IO ()
main = do
  forest <- readFile "input.txt"
  putStr "Part 1: " >> print (countSquares (forestToTrees forest) (\dx dy -> dx > 0 && dy == 0))
  putStr "Part 2: " >> print (countSquares (forestToTrees forest) (\dx dy -> dx > 0 && dy >= 0))
