public class TwoAccounts {
    public static void main(String[] args) {
        Account a = new Account(1000);
        Account b = new Account(1000);

        a.withdraw(300);

        System.out.println("a の残高 " + a.getBalance());
        System.out.println("b の残高 " + b.getBalance());
    }
}
