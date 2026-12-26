record Mul(Expr left, Expr right) implements Expr {
    public int eval() {
        return left.eval() * right.eval();
    }

    public String show() {
        return "(" + left.show() + " * " + right.show() + ")";
    }
}
