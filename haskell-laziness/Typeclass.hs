-- 題材B：式の評価
data Expr
  = Num Int
  | Add Expr Expr
  | Mul Expr Expr

eval :: Expr -> Int
eval (Num n) = n
eval (Add a b) = eval a + eval b
eval (Mul a b) = eval a * eval b

-- 標準の型クラス Show の約束を、Expr に足す
instance Show Expr where
  show (Num n) = show n
  show (Add a b) = "(" ++ show a ++ " + " ++ show b ++ ")"
  show (Mul a b) = "(" ++ show a ++ " * " ++ show b ++ ")"

-- 自前の型クラス
class Pretty a where
  pretty :: a -> String

-- Int は標準の型。定義には手を入れずに、あとから約束を足す
instance Pretty Int where
  pretty n = "Int " ++ show n

instance Pretty Expr where
  pretty e = show e ++ " = " ++ show (eval e)

-- 「Pretty の約束を満たす型なら何でも」受け取る関数
printAll :: Pretty a => [a] -> IO ()
printAll xs = mapM_ putStrLn (map pretty xs)

sample :: Expr
sample = Add (Num 1) (Mul (Num 2) (Num 3))

main :: IO ()
main = do
  print (eval sample)
  print sample
  printAll [sample, Num 10]
  printAll [1200 :: Int]
