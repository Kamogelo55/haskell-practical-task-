import Data.List (sortOn)

-- HC1T1 - Task 1: Function Composition
double :: Num a => a -> a
double x = x * 2

increment :: Num a => a -> a
increment x = x + 1

doubleThenIncrement :: Num a => a -> a
doubleThenIncrement = increment . double


-- HC1T2 - Task 2: Pure Function Example
circleArea :: Floating a => a -> a
circleArea r = pi * r * r


-- HC1T3 - Task 3: Checking if a Number is Greater than 18
greaterThan18 :: (Ord a, Num a) => a -> Bool
greaterThan18 x = x > 18


-- HC1T4 - Task 4: Composing a Function to Process Player Data
extractPlayers :: [(String, Int)] -> [String]
extractPlayers = map fst

sortByScore :: [(String, Int)] -> [(String, Int)]
sortByScore = reverse . sortOn snd

topThree :: [(String, Int)] -> [(String, Int)]
topThree = take 3

getTopThreePlayers :: [(String, Int)] -> [String]
getTopThreePlayers = extractPlayers . topThree . sortByScore


-- HC1T5 - Task 5: Laziness in Haskell
infiniteNumbers :: [Integer]
infiniteNumbers = [1..]

takeN :: Int -> [a] -> [a]
takeN n xs = take n xs


-- HC1T6 - Task 6: Using Type Signatures
addNumbers :: Int -> Int -> Int
addNumbers x y = x + y


-- HC1T7 - Task 7: Converting Fahrenheit to Celsius
fToC :: Floating a => a -> a
fToC f = (f - 32) * (5/9)


-- HC1T8 - Task 8: Higher-Order Functions
applyTwice :: (a -> a) -> a -> a
applyTwice f x = f (f x)


-- Main to demonstrate some functions
main :: IO ()
main = do
  putStrLn $ "Double then increment 3: " ++ show (doubleThenIncrement 3)
  putStrLn $ "Area of circle radius 5: " ++ show (circleArea 5)
  putStrLn $ "Is 20 greater than 18? " ++ show (greaterThan18 20)
  let players = [("Alice", 50), ("Bob", 75), ("Charlie", 60), ("Dave", 80)]
  putStrLn $ "Top three players: " ++ show (getTopThreePlayers players)
  putStrLn $ "First 5 infinite numbers: " ++ show (takeN 5 infiniteNumbers)
  putStrLn $ "Sum of 10 and 15: " ++ show (addNumbers 10 15)
  putStrLn $ "Fahrenheit 100 in Celsius: " ++ show (fToC 100)
  putStrLn $ "Apply increment twice to 5: " ++ show (applyTwice increment 5)
