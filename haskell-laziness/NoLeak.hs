import Data.List (foldl')

-- foldl'：1つ進むたびに、足し算を済ませる
main :: IO ()
main = print (foldl' (+) 0 [1 .. 10000000 :: Int])
