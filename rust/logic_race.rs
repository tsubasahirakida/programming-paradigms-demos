// コンパイルは通る。残高の確認と引き出しで、ロックを2回に分けた版
use std::sync::Mutex;
use std::thread;
use std::time::Duration;

struct Account {
    balance: i64,
}

fn withdraw(account: &Mutex<Account>, amount: i64) {
    let enough = account.lock().unwrap().balance >= amount; // ここでロックは外れる
    if enough {
        thread::sleep(Duration::from_millis(100)); // 入れ違いを起きやすくする
        account.lock().unwrap().balance -= amount;
    }
}

fn main() {
    let account = Mutex::new(Account { balance: 1000 });

    thread::scope(|s| {
        s.spawn(|| withdraw(&account, 800));
        s.spawn(|| withdraw(&account, 800));
    });

    println!("残高 {}", account.lock().unwrap().balance);
}
