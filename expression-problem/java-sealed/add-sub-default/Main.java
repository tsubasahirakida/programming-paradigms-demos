public class Main {
    public static void main(String[] args) {
        Expr tree = new Add(new Num(1), new Mul(new Num(2), new Num(3)));
        System.out.println(Ops.eval(tree));
        System.out.println(Ops.show(tree));

        Expr sub = new Sub(new Num(7), new Num(2));
        System.out.println(Ops.eval(sub));
        System.out.println(Ops.show(sub));
    }
}
