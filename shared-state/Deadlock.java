// 2 つの口座の間で、逆向きの送金を同時に行う
// 2 秒待っても終わらなければ、そう表示して終了する
public class Deadlock {
    public static void main(String[] args) throws InterruptedException {
        SyncAccount a = new SyncAccount(1000);
        SyncAccount b = new SyncAccount(1000);

        Thread t1 = new Thread(() -> transfer(a, b, 100));
        Thread t2 = new Thread(() -> transfer(b, a, 200));
        // デーモンスレッドにすると、main が終われば待ち続けていても JVM が終了する
        t1.setDaemon(true);
        t2.setDaemon(true);
        t1.start();
        t2.start();

        t1.join(2000);
        t2.join(2000);

        if (t1.isAlive() || t2.isAlive()) {
            System.out.println("2 秒待っても送金が終わらない");
            System.out.println("t1: " + t1.getState() + " / t2: " + t2.getState());
        } else {
            System.out.println("送金が終わった");
        }
    }

    // 送り元、送り先の順にロックを取る
    static void transfer(SyncAccount from, SyncAccount to, int amount) {
        synchronized (from) {
            pause();
            synchronized (to) {
                if (from.withdraw(amount)) {
                    to.deposit(amount);
                }
            }
        }
    }

    // 相手のスレッドが 1 つめのロックを取るのを待つための、わざとの停止
    static void pause() {
        try {
            Thread.sleep(100);
        } catch (InterruptedException e) {
            throw new RuntimeException(e);
        }
    }
}
