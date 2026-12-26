public class Main {
    public static void main(String[] args) {
        Account a = new Account(1000);

        boolean ok = a.deposit(500);
        report("deposit", 500, ok, a);
        ok = a.withdraw(2000);
        report("withdraw", 2000, ok, a);
        ok = a.withdraw(300);
        report("withdraw", 300, ok, a);
    }

    static void report(String name, int amount, boolean ok, Account a) {
        String result = ok ? "成功" : "失敗";
        System.out.println(name + " " + amount + ": " + result + " 残高 " + a.getBalance());
    }
}
