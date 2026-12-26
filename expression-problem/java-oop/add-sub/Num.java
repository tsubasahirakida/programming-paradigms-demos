record Num(int value) implements Expr {
    public int eval() {
        return value;
    }

    public String show() {
        return String.valueOf(value);
    }
}
