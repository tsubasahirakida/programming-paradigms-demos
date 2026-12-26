// Go には、フィールドの書き換えを禁じる指定がない
package main

import "fmt"

type Account struct {
	Balance int
}

// 値で受け取ると、書き換わるのはコピー
func overwrite(a Account) {
	a.Balance = -500
}

func main() {
	account := Account{Balance: 1000}
	overwrite(account)
	fmt.Println(account.Balance)

	// 変数を持っている側は、そのまま書き換えられる
	account.Balance = -500
	fmt.Println(account.Balance)
}
