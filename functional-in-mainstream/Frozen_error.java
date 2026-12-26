// これはコンパイルエラーになるのが正しい
class Main {
    public static void main(String[] args) {
        System.out.println(new Frozen(1000).balance());
    }
}

record Frozen(int balance) {
    // record 自身のメソッドからでも、書き換えられない
    void overwrite() {
        balance = -500;
    }
}
