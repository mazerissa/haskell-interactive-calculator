import Text.Read (readMaybe)

first_number :: String
first_number = "Enter first number: "

choose :: String
choose = "Choose symbol (+ - * /): "

second_number :: String
second_number = "Enter second number: "

apply :: Int -> String -> Int -> Maybe Int
apply x "+" y = Just (x + y)
apply x "-" y = Just (x - y)
apply x "*" y = Just (x * y)
apply x "/" y
  | y /= 0    = Just (x `div` y)
  | otherwise = Nothing
apply _ _ _   = Nothing


main :: IO ()
main = do
    putStrLn first_number
    input1 <- getLine

    putStrLn choose
    op <- getLine

    putStrLn second_number
    input2 <- getLine

    let mx = readMaybe input1 :: Maybe Int
    let my = readMaybe input2 :: Maybe Int

    case (mx, my) of
        (Just x, Just y) ->
            case apply x op y of
                Just result ->
                    putStrLn ("Result: " ++ show result)
                Nothing ->
                    putStrLn "Invalid operator or division by zero"
        _ ->
            putStrLn "Invalid number input"
