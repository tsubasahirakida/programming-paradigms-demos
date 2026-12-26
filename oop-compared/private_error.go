//go:build ignore

// これはコンパイルエラーになるのが正しい
package main

import (
	"fmt"

	"oop-compared/account"
)

func main() {
	a := account.New(1000)
	a.balance = -500
	fmt.Println(a.Balance())
}
