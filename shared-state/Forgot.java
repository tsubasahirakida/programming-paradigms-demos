// deposit には synchronized を付けたが、withdraw に付け忘れた版
// コンパイルは通り、警告も出ない
public class Forgot {
    public static void main(String[] args) throws InterruptedException {
        ForgetAccount a = new ForgetAccount(1_000_000);

        // 2 スレッドが入金し、2 スレッドが出金する。回数は同じなので、残高は変わらないはず
        Thread in = new Thread(() -> {
            try {
                Threads.run(2, 100_000, () -> a.deposit(1));
            } catch (InterruptedException e) {
                throw new RuntimeException(e);
            }
        });
        Thread out = new Thread(() -> {
            try {
                Threads.run(2, 100_000, () -> a.withdraw(1));
            } catch (InterruptedException e) {
                throw new RuntimeException(e);
            }
        });
        in.start();
        out.start();
        in.join();
        out.join();

        System.out.println("期待 1000000 実際 " + a.getBalance());
    }
}

class ForgetAccount {
    private int balance;

    ForgetAccount(int initial) {
        this.balance = initial;
    }

    synchronized boolean deposit(int amount) {
        if (amount <= 0) {
            return false;
        }
        balance = balance + amount;
        return true;
    }

    // synchronized の付け忘れ
    boolean withdraw(int amount) {
        if (amount <= 0 || amount > balance) {
            return false;
        }
        balance = balance - amount;
        return true;
    }

    synchronized int getBalance() {
        return balance;
    }
}
