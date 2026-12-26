struct Account {
    balance: i64,
}

impl Account {
    fn deposit(&mut self, amount: i64) -> Result<(), String> {
        if amount <= 0 {
            return Err(String::from("金額が 0 以下"));
        }
        self.balance += amount;
        Ok(())
    }

    fn withdraw(&mut self, amount: i64) -> Result<(), String> {
        if amount <= 0 {
            return Err(String::from("金額が 0 以下"));
        }
        if amount > self.balance {
            return Err(String::from("残高が足りない"));
        }
        self.balance -= amount;
        Ok(())
    }
}

fn report(result: Result<(), String>, account: &Account) {
    match result {
        Ok(()) => println!("成功 残高 {}", account.balance),
        Err(reason) => println!("失敗（{reason}） 残高 {}", account.balance),
    }
}

fn main() {
    let mut account = Account { balance: 1000 };

    let result = account.deposit(500);
    report(result, &account);

    let result = account.withdraw(2000);
    report(result, &account);

    let result = account.withdraw(300);
    report(result, &account);

    println!("最後の残高 {}", account.balance);
}
