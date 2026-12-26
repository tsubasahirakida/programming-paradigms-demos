// 第6章の Account と同じもの。ロックは持たない
class Account {
    private int balance;

    Account(int initial) {
        this.balance = initial;
    }

    // 成功は true、失敗は false を返す
    boolean deposit(int amount) {
        if (amount <= 0) {
            return false;
        }
        balance = balance + amount;
        return true;
    }

    boolean withdraw(int amount) {
        if (amount <= 0 || amount > balance) {
            return false;
        }
        balance = balance - amount;
        return true;
    }

    int getBalance() {
        return balance;
    }
}
