// 同じ口座を、複数の goroutine がそのまま書き換える
package main

import "fmt"

func main() {
	a := New(1000)
	parallel(1000, 1, func() { a.Deposit(1) })
	fmt.Println("1000 goroutine x 1 回: 期待 2000 実際", a.Balance())

	b := New(1000)
	parallel(4, 100_000, func() { b.Deposit(1) })
	fmt.Println("4 goroutine x 100000 回: 期待 401000 実際", b.Balance())
}
