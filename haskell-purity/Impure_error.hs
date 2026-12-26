-- これはコンパイルエラーになるのが正しい
-- 型に IO が付かない関数の中で、画面に出力しようとしている
deposit :: Int -> Int -> Int
deposit amount balance = do
  putStrLn "deposit"
  balance + amount

main :: IO ()
main = print (deposit 500 1000)
