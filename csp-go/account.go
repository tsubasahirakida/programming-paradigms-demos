package main

import "sync"

// 第11章の Account と同じもの。ロックは持たない
type Account struct {
	balance int
}

func New(initial int) *Account {
	return &Account{balance: initial}
}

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

// n 個の goroutine が、それぞれ times 回 op を呼ぶ。全部終わるまで待つ
func parallel(n, times int, op func()) {
	var wg sync.WaitGroup
	for range n {
		wg.Go(func() {
			for range times {
				op()
			}
		})
	}
	wg.Wait()
}
