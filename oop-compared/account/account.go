// 題材A：銀行口座。balance は小文字で始まるので、account パッケージの外から触れない
package account

type Account struct {
	balance int
}

func New(initial int) *Account {
	return &Account{balance: initial}
}

// 成功は true、失敗は false を返す
func (a *Account) Deposit(amount int) bool {
	if amount <= 0 {
		return false
	}
	a.balance += amount
	return true
}

func (a *Account) Withdraw(amount int) bool {
	if amount <= 0 || amount > a.balance {
		return false
	}
	a.balance -= amount
	return true
}

func (a *Account) Balance() int {
	return a.balance
}
