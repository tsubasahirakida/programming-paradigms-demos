import java.util.concurrent.atomic.AtomicInteger;

// synchronized を書かずに済む部品の例
public class Atomic {
    public static void main(String[] args) throws InterruptedException {
        AtomicInteger balance = new AtomicInteger(1000);
        Threads.run(4, 100_000, () -> balance.addAndGet(1));
        System.out.println("期待 401000 実際 " + balance.get());
    }
}
