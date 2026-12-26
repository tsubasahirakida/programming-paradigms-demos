// これはコンパイルエラーになるのが正しい
mod bank {
    pub struct Account {
        balance: i64, // pub を付けていないので、mod の外から触れない
    }

    impl Account {
        pub fn new() -> Self {
            Account { balance: 1000 }
        }

        pub fn balance(&self) -> i64 {
            self.balance
        }
    }
}

fn main() {
    let mut account = bank::Account::new();
    account.balance = -500;
    println!("{}", account.balance());
}
