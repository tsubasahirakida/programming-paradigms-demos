// コンパイルは通り、実行中に止まるのが正しい（第5章の overflow.c と同じ間違い）
struct Account {
    history: [i64; 3], // 直近の操作の金額
    balance: i64,
}

fn main() {
    let mut account = Account { history: [0; 3], balance: 1000 };

    println!("前: 残高 {}", account.balance);
    // 0..=3 は間違いで、正しくは 0..3
    for i in 0..=3 {
        account.history[i] = -500;
    }
    println!("後: 残高 {}", account.balance);
}
