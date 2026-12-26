// 複数のスレッドで同じ処理をくり返す、デモ用の道具
class Threads {
    // threads 個のスレッドが、それぞれ times 回 op を呼ぶ。全部終わるまで待つ
    static void run(int threads, int times, Runnable op) throws InterruptedException {
        Thread[] list = new Thread[threads];
        for (int i = 0; i < threads; i++) {
            list[i] = new Thread(() -> {
                for (int n = 0; n < times; n++) {
                    op.run();
                }
            });
            list[i].start();
        }
        for (Thread t : list) {
            t.join();
        }
    }
}
