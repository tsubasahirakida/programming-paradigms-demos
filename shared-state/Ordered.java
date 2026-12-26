// ロックを取る順番を、送金の向きに関係なく id の小さい順にそろえる
public class Ordered {
    public static void main(String[] args) throws InterruptedException {
        NumberedAccount a = new NumberedAccount(1, 1000);
        NumberedAccount b = new NumberedAccount(2, 1000);

        Thread t1 = new Thread(() -> transfer(a, b, 100));
        Thread t2 = new Thread(() -> transfer(b, a, 200));
        t1.start();
        t2.start();
        t1.join();
        t2.join();

        System.out.println("a: " + a.balance + " / b: " + b.balance);
    }

    static void transfer(NumberedAccount from, NumberedAccount to, int amount) {
        NumberedAccount first = from.id < to.id ? from : to;
        NumberedAccount second = from.id < to.id ? to : from;
        synchronized (first) {
            synchronized (second) {
                if (amount > 0 && amount <= from.balance) {
                    from.balance -= amount;
                    to.balance += amount;
                }
            }
        }
    }
}

class NumberedAccount {
    final int id;
    int balance;

    NumberedAccount(int id, int initial) {
        this.id = id;
        this.balance = initial;
    }
}
