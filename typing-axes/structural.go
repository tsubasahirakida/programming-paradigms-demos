package main

import "fmt"

type Account interface {
	Withdraw(amount int) bool
	Balance() int
}

// Account を満たすとは、どこにも書いていない
type Wallet struct{ balance int }

func (w *Wallet) Withdraw(amount int) bool {
	if amount <= 0 || amount > w.balance {
		return false
	}
	w.balance -= amount
	return true
}

func (w *Wallet) Balance() int { return w.balance }

func pay(account Account) {
	account.Withdraw(300)
	fmt.Println(account.Balance())
}

func main() {
	pay(&Wallet{balance: 1000})
}
