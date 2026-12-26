-- これはコンパイルエラーになるのが正しい
-- Bool には Pretty の約束を足していない
class Pretty a where
  pretty :: a -> String

instance Pretty Int where
  pretty n = "Int " ++ show n

main :: IO ()
main = putStrLn (pretty True)
