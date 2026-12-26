-- foldl：足し算を後回しにして、式をためる
main :: IO ()
main = print (foldl (+) 0 [1 .. 10000000 :: Int])
