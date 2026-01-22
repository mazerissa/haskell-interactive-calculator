{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE OverloadedLabels #-}
module Main where
import qualified GI.Gtk as Gtk
import Data.GI.Base
import qualified Data.Text as T
import Text.Read (readMaybe)
import Data.Char (isDigit)
toNumber :: String -> Double
toNumber str = maybe 0 id (readMaybe str)
solveEquation :: T.Text -> T.Text
solveEquation input = 
    let tokens = tokenize (T.unpack (T.replace " " "" input))
        simplified = handleHighPriorityOps tokens
        finalResult = handleLowPriorityOps simplified
    in T.pack (show finalResult)
tokenize :: String -> [String]
tokenize [] = []
tokenize (x:xs)
    | x `elem` ("+-*/" :: String) = [x] : tokenize xs
    | isDigit x || x == '.'       = let (num, rest) = span (\c -> isDigit c || c == '.') (x:xs)
                                    in num : tokenize rest
    | otherwise                   = tokenize xs
handleHighPriorityOps :: [String] -> [String]
handleHighPriorityOps (a:op:b:rest)
    | op == "*" = handleHighPriorityOps (show (toNumber a * toNumber b) : rest)
    | op == "/" = handleHighPriorityOps (show (if toNumber b /= 0 then toNumber a / toNumber b else 0) : rest)
    | otherwise = a : op : handleHighPriorityOps (b:rest)
handleHighPriorityOps tokens = tokens
handleLowPriorityOps :: [String] -> Double
handleLowPriorityOps [] = 0
handleLowPriorityOps [finalVal] = toNumber finalVal
handleLowPriorityOps (a:op:b:rest)
    | op == "+" = handleLowPriorityOps (show (toNumber a + toNumber b) : rest)
    | op == "-" = handleLowPriorityOps (show (toNumber a - toNumber b) : rest)
    | otherwise = toNumber a
handleLowPriorityOps (a:_) = toNumber a
main :: IO ()
main = do
    _ <- Gtk.init Nothing
    window <- new Gtk.Window 
        [ #title := "Calculator"
        , #defaultWidth := 300
        , #defaultHeight := 400 
        ]
    _ <- on window #destroy Gtk.mainQuit
    layout <- new Gtk.Box [ #orientation := Gtk.OrientationVertical, #spacing := 5 ]
    #add window layout
    display <- new Gtk.Entry 
        [ #editable := False
        , #xalign := 1.0
        , #margin := 12
        , #placeholderText := "Enter math..." 
        ]
    #packStart layout display False False 0
    grid <- new Gtk.Grid 
        [ #columnSpacing := 6
        , #rowSpacing := 6
        , #columnHomogeneous := True
        , #rowHomogeneous := True
        , #margin := 12
        ]
    #packStart layout grid True True 0
    let createButton (label, x, y) = do
            btn <- new Gtk.Button [ #label := label ]
            _ <- on btn #clicked $ do
                currentText <- Gtk.entryGetText display
                case label of
                    "C" -> Gtk.entrySetText display ""
                    "=" -> Gtk.entrySetText display (solveEquation currentText)
                    _   -> Gtk.entrySetText display (currentText <> label)
            #attach grid btn x y 1 1
    let keypadLayout = 
            [ ("7",0,0), ("8",1,0), ("9",2,0), ("/",3,0)
            , ("4",0,1), ("5",1,1), ("6",2,1), ("*",3,1)
            , ("1",0,2), ("2",1,2), ("3",2,2), ("-",3,2)
            , ("0",0,3), ("C",1,3), ("=",2,3), ("+",3,3) 
            ]
    mapM_ createButton keypadLayout
    #showAll window
    Gtk.main