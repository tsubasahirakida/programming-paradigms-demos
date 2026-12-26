class Ops {
    static int eval(Expr e) {
        return switch (e) {
            case Num(int value) -> value;
            case Add(Expr left, Expr right) -> eval(left) + eval(right);
            case Mul(Expr left, Expr right) -> eval(left) * eval(right);
            case Sub(Expr left, Expr right) -> eval(left) - eval(right);
        };
    }

    static String show(Expr e) {
        return switch (e) {
            case Num(int value) -> String.valueOf(value);
            case Add(Expr left, Expr right) -> "(" + show(left) + " + " + show(right) + ")";
            case Mul(Expr left, Expr right) -> "(" + show(left) + " * " + show(right) + ")";
            case Sub(Expr left, Expr right) -> "(" + show(left) + " - " + show(right) + ")";
        };
    }
}
