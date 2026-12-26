use std::sync::{Arc, Mutex};
use std::thread;

struct Account {
    balance: i64,
}

impl Account {
    fn deposit(&mut self, amount: i64) {
        self.balance += amount;
    }
}

// threads 個のスレッドが、それぞれ times 回 1 を入金する。終わったら残高を返す
fn run(threads: usize, times: usize) -> i64 {
    // Mutex は口座を包み、Arc はその包みを複数の持ち主で共有する
    let account = Arc::new(Mutex::new(Account { balance: 1000 }));

    let mut handles = Vec::new();
    for _ in 0..threads {
        let account = Arc::clone(&account);
        handles.push(thread::spawn(move || {
            for _ in 0..times {
                account.lock().unwrap().deposit(1);
            }
        }));
    }
    for handle in handles {
        handle.join().unwrap();
    }

    let balance = account.lock().unwrap().balance;
    balance
}

fn main() {
    println!("1000 スレッド x 1 回: 期待 2000 実際 {}", run(1000, 1));
    println!("4 スレッド x 100000 回: 期待 401000 実際 {}", run(4, 100_000));
}
