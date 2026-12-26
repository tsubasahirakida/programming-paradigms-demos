class Ops {
    static int eval(Expr e) {
        return switch (e) {
            case Num(int value) -> value;
            case Add(Expr left, Expr right) -> eval(left) + eval(right);
            case Mul(Expr left, Expr right) -> eval(left) * eval(right);
            default -> 0; // 追加：Sub はここに来る
        };
    }

    static String show(Expr e) {
        return switch (e) {
            case Num(int value) -> String.valueOf(value);
            case Add(Expr left, Expr right) -> "(" + show(left) + " + " + show(right) + ")";
            case Mul(Expr left, Expr right) -> "(" + show(left) + " * " + show(right) + ")";
            default -> "?"; // 追加：Sub はここに来る
        };
    }
}
