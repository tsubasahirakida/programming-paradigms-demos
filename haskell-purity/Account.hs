-- 題材A：銀行口座。残高は書き換えず、新しい残高を返す
data Op = Deposit Int | Withdraw Int

deposit :: Int -> Int -> Either String Int
deposit amount balance
  | amount <= 0 = Left "amount must be positive"
  | otherwise = Right (balance + amount)

withdraw :: Int -> Int -> Either String Int
withdraw amount balance
  | amount <= 0 = Left "amount must be positive"
  | amount > balance = Left "insufficient balance"
  | otherwise = Right (balance - amount)

-- 手数料 100 を付けた出金。どちらかが失敗したら、そこで終わる
withdrawWithFee :: Int -> Int -> Either String Int
withdrawWithFee amount balance = do
  rest <- withdraw amount balance
  withdraw 100 rest

-- 操作を1つ適用する。失敗したら残高は変わらない
step :: Int -> Op -> Int
step balance op =
  case result of
    Left _ -> balance
    Right next -> next
  where
    result = case op of
      Deposit amount -> deposit amount balance
      Withdraw amount -> withdraw amount balance

ops :: [Op]
ops = [Deposit 500, Withdraw 2000, Withdraw 300]

main :: IO ()
main = do
  print (withdraw 2000 1500)
  print (scanl step 1000 ops)
  print (withdrawWithFee 300 1000)
  print (withdrawWithFee 1000 1000)
