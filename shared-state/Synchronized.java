public class Synchronized {
    public static void main(String[] args) throws InterruptedException {
        SyncAccount a = new SyncAccount(1000);
        Threads.run(1000, 1, () -> a.deposit(1));
        System.out.println("1000 スレッド x 1 回: 期待 2000 実際 " + a.getBalance());

        SyncAccount b = new SyncAccount(1000);
        Threads.run(4, 100_000, () -> b.deposit(1));
        System.out.println("4 スレッド x 100000 回: 期待 401000 実際 " + b.getBalance());
    }
}
