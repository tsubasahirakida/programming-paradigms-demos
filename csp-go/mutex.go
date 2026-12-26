// sync.Mutex で、1つずつ触る
package main

import (
	"fmt"
	"sync"
)

type LockedAccount struct {
	mu      sync.Mutex
	account *Account
}

func (l *LockedAccount) Deposit(amount int) bool {
	l.mu.Lock()
	defer l.mu.Unlock()
	return l.account.Deposit(amount)
}

func (l *LockedAccount) Balance() int {
	l.mu.Lock()
	defer l.mu.Unlock()
	return l.account.Balance()
}

func main() {
	a := &LockedAccount{account: New(1000)}
	parallel(1000, 1, func() { a.Deposit(1) })
	fmt.Println("1000 goroutine x 1 回: 期待 2000 実際", a.Balance())

	b := &LockedAccount{account: New(1000)}
	parallel(4, 100_000, func() { b.Deposit(1) })
	fmt.Println("4 goroutine x 100000 回: 期待 401000 実際", b.Balance())
}
