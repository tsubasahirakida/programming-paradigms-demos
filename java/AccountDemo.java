public class AccountDemo {
    public static void main(String[] args) {
        run("Basic", new BasicAccount(1000));
        run("Fee", new FeeAccount(1000));
    }

    // 引数の型はインターフェース。どのクラスの口座かは知らない
    static void run(String name, Account a) {
        report(name, "deposit", 500, a.deposit(500), a);
        report(name, "withdraw", 2000, a.withdraw(2000), a);
        report(name, "withdraw", 300, a.withdraw(300), a);
    }

    static void report(String name, String op, int amount, boolean ok, Account a) {
        String result = ok ? "成功" : "失敗";
        System.out.println(name + " " + op + " " + amount + ": " + result + " 残高 " + a.getBalance());
    }
}

interface Account {
    boolean deposit(int amount);

    boolean withdraw(int amount);

    int getBalance();
}

class BasicAccount implements Account {
    private int balance;

    BasicAccount(int initial) {
        this.balance = initial;
    }

    public boolean deposit(int amount) {
        if (amount <= 0) {
            return false;
        }
        balance = balance + amount;
        return true;
    }

    public boolean withdraw(int amount) {
        if (amount <= 0 || amount > balance) {
            return false;
        }
        balance = balance - amount;
        return true;
    }

    public int getBalance() {
        return balance;
    }
}

// 引き出すたびに、手数料 100 がかかる口座
class FeeAccount extends BasicAccount {
    private static final int FEE = 100;

    FeeAccount(int initial) {
        super(initial);
    }

    @Override
    public boolean withdraw(int amount) {
        if (amount <= 0) {
            return false;
        }
        return super.withdraw(amount + FEE);
    }
}
