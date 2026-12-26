// Account の全部のメソッドに synchronized を付けた版
class SyncAccount {
    private int balance;

    SyncAccount(int initial) {
        this.balance = initial;
    }

    synchronized boolean deposit(int amount) {
        if (amount <= 0) {
            return false;
        }
        balance = balance + amount;
        return true;
    }

    synchronized boolean withdraw(int amount) {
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
