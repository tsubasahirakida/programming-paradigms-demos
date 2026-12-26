// これはコンパイルエラーになるのが正しい
public class NoSuchMethod {
    public static void main(String[] args) {
        System.out.println("この行も実行されない");
        Expr tree = new Num(1);
        tree.simplify();
    }
}
