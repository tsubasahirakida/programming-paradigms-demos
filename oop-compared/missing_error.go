//go:build ignore

// これはコンパイルエラーになるのが正しい
package main

import "fmt"

type Expr interface {
	Eval() int
	Show() string
}

// Show はあるが Eval がない
type Receipt struct{ amount int }

func (r Receipt) Show() string { return fmt.Sprintf("領収 %d円", r.amount) }

func main() {
	fmt.Println("この行も実行されない")
	var e Expr = Receipt{1200}
	fmt.Println(e.Show())
}
