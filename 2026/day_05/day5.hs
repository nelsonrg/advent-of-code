import qualified Data.Set as Set
import Numeric (showOct)

type Button = Int -> Int

data BfsState = BfsState
  { visited :: Set.Set Int
  , frontier :: Set.Set Int
  }

bfsStep :: [Button] -> BfsState -> BfsState
bfsStep buttons state = BfsState
  { visited = newVisited
  , frontier = newFrontier
  }
  where 
    nextAll = Set.filter (<= 9999) $ Set.fromList (buttons <*> Set.toList (frontier state))
    newFrontier = Set.difference nextAll (visited state)
    newVisited = Set.union (visited state) newFrontier

reachableInSteps :: Int -> Int -> [Button] -> Set.Set Int
reachableInSteps k initial buttons = visited finalState
  where
    start = BfsState { visited = Set.empty, frontier = Set.singleton initial }
    finalState = iterate (bfsStep buttons) start !! k

allReachable :: Int -> [Button] -> Set.Set Int
allReachable initial buttons = visited finalState
  where
    start = BfsState { visited = Set.empty, frontier = Set.singleton initial }
    finalState = until (Set.null . frontier) (bfsStep buttons) start

parseButtons :: String -> [Button]
parseButtons = map (parseButton . init . drop 1) . words
  where
    parseButton :: String -> Button
    parseButton "bksp" =  (`div` 10)
    parseButton "oct" = read . flip showOct ""
    parseButton ('*':n) = (* read n)
    parseButton ('/':n) = (`div` read n)
    parseButton str
      | Just (a, b) <- splitArrow str = replaceDigits a b
      | otherwise = \x -> x * 10 + read str

splitArrow :: String -> Maybe (String, String)
splitArrow s = case break (== '-') s of
  (a, '-':'>':b) -> Just (a, b)
  _ -> Nothing

replaceDigits :: String -> String -> Int -> Int
replaceDigits from to = read . go . show
  where
    len = length from
    go [] = []
    go s@(c:cs)
      | take len s == from = to ++ go (drop len s)
      | otherwise = c : go cs

part1 :: String -> Int
part1 = sum . reachableInSteps 3 0 . parseButtons

part2 :: String -> Int
part2 = sum . allReachable 0 . parseButtons

main :: IO()
main = do
  contents <- readFile "input.txt"
  putStrLn $ "Part 1: " ++ show (part1 contents)
  putStrLn $ "Part 2: " ++ show (part2 contents)
