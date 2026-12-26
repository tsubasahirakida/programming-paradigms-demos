// これはコンパイルエラーになるのが正しい
public class Nominal {
    public static void main(String[] args) {
        print(new Literal(5));
    }

    static void print(Expr e) {
        System.out.println(e.show() + " = " + e.eval());
    }
}

// eval と show を持つが、implements Expr と書いていない
class Literal {
    private final int value;

    Literal(int value) {
        this.value = value;
    }

    public int eval() {
        return value;
    }

    public String show() {
        return String.valueOf(value);
    }
}
