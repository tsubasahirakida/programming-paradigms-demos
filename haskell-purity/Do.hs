main :: IO ()
main = do
  -- let は名前を付けるだけ。ここではまだ何も出力されない
  let ask = putStrLn "amount?"
  ask
  line <- getLine
  let amount = read line :: Int
  print (1000 + amount)
  ask
