// これはコンパイルエラーになるのが正しい
public class Broken {
    public static void main(String[] args) {
        Account a = new Account(1000);
        a.balance = -500;
        System.out.println(a.getBalance());
    }
}
