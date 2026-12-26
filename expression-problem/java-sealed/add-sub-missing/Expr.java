// 形2（関数型の形）：種類を sealed で閉じて宣言し、操作は外の関数にする
sealed interface Expr permits Num, Add, Mul, Sub {
}
