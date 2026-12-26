-- 2つめの引数を使わない関数
keepFirst :: Int -> Int -> Int
keepFirst x _ = x

main :: IO ()
main = do
  print (take 5 [1 ..])
  print (take 5 (filter even (map (* 3) [1 ..])))
  print (keepFirst 1 undefined)
