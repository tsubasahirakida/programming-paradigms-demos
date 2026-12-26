// Java 25 の短い書き方。クラスと public static を書かなくてよい
void main() {
    var tree = new Add(new Num(1), new Mul(new Num(2), new Num(3)));
    IO.println(tree.eval());
    IO.println(tree.show());
}
