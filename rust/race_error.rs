// これはコンパイルエラーになるのが正しい
use std::thread;

struct Account {
    balance: i64,
}

impl Account {
    fn deposit(&mut self, amount: i64) {
        self.balance += amount;
    }
}

fn main() {
    let mut account = Account { balance: 1000 };

    // scope の中で作ったスレッドは、scope を抜けるまでに全部終わる
    thread::scope(|s| {
        for _ in 0..1000 {
            s.spawn(|| account.deposit(1));
        }
    });

    println!("{}", account.balance);
}
