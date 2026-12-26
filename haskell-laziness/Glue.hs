-- 候補を作る側：平方根の近似値を、良くしながら無限に並べる
next :: Double -> Double -> Double
next n x = (x + n / x) / 2

approximations :: Double -> [Double]
approximations n = iterate (next n) 1

-- どこまで使うかを決める側：隣り合う2つの差が eps 以下になったら止める
within :: Double -> [Double] -> Double
within eps (a : b : rest)
  | abs (a - b) <= eps = b
  | otherwise = within eps (b : rest)

main :: IO ()
main = do
  print (take 5 (approximations 2))
  print (within 0.000001 (approximations 2))

  -- 別の「候補を作る側」と「決める側」の組
  print (takeWhile (< 1000) (iterate (* 2) 1))
