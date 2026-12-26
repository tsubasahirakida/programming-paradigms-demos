// 追加：新しい種類は、新しいクラスを1つ書く
record Sub(Expr left, Expr right) implements Expr {
    public int eval() {
        return left.eval() - right.eval();
    }

    public String show() {
        return "(" + left.show() + " - " + right.show() + ")";
    }
}
