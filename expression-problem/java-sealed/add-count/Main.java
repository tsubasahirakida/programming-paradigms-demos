public class Main {
    public static void main(String[] args) {
        Expr tree = new Add(new Num(1), new Mul(new Num(2), new Num(3)));
        System.out.println(Ops.eval(tree));
        System.out.println(Ops.show(tree));
        System.out.println(Count.count(tree));
    }
}
