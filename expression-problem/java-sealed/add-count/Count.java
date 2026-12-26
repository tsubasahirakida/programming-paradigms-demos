// 追加：新しい操作は、新しいファイルに関数を1つ書く
class Count {
    static int count(Expr e) {
        return switch (e) {
            case Num(int value) -> 1;
            case Add(Expr left, Expr right) -> count(left) + count(right);
            case Mul(Expr left, Expr right) -> count(left) + count(right);
        };
    }
}
