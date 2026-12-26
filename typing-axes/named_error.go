// これはコンパイルエラーになるのが正しい
package main

import "fmt"

type Money struct{ amount int }
type Points struct{ amount int }

func deposit(balance int, money Money) int {
	return balance + money.amount
}

func main() {
	points := Points{amount: 500}
	fmt.Println(deposit(1000, points))
}
