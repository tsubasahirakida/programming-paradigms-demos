// 題材A：新しい口座を返す関数を、for で畳む
package main

import (
	"errors"
	"fmt"
)

type Account struct {
	Balance int
}

type Op struct {
	Kind   string
	Amount int
}

func deposit(a Account, amount int) (Account, error) {
	if amount <= 0 {
		return a, errors.New("金額が 0 以下")
	}
	return Account{Balance: a.Balance + amount}, nil
}

func withdraw(a Account, amount int) (Account, error) {
	if amount <= 0 {
		return a, errors.New("金額が 0 以下")
	}
	if amount > a.Balance {
		return a, errors.New("残高が足りない")
	}
	return Account{Balance: a.Balance - amount}, nil
}

func run(a Account, op Op) (Account, error) {
	switch op.Kind {
	case "deposit":
		return deposit(a, op.Amount)
	case "withdraw":
		return withdraw(a, op.Amount)
	}
	return a, errors.New("知らない操作")
}

func main() {
	ops := []Op{{"deposit", 500}, {"withdraw", 2000}, {"withdraw", 300}}

	first := Account{Balance: 1000}
	last := first
	for _, op := range ops {
		next, err := run(last, op)
		if err != nil {
			fmt.Printf("失敗（%v） 残高 %d\n", err, last.Balance)
			continue
		}
		last = next
		fmt.Printf("成功 残高 %d\n", last.Balance)
	}
	fmt.Printf("最後の残高 %d（最初の口座は %d のまま）\n", last.Balance, first.Balance)

	// filter と map にあたる処理は、for で書く
	var tried []int
	for _, op := range ops {
		if op.Kind == "withdraw" {
			tried = append(tried, op.Amount)
		}
	}
	fmt.Println(tried)
}
