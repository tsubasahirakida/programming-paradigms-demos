// 口座を持つ goroutine を1つだけにして、ほかはチャネルで頼む
package main

import "fmt"

type request struct {
	kind   string // "deposit" か "balance"
	amount int
	reply  chan int // 残高の返事を受け取るチャネル
}

// 口座はこの関数の中だけにある。外に場所を渡さない
func serve(initial int, requests <-chan request) {
	account := New(initial)
	for req := range requests {
		switch req.kind {
		case "deposit":
			account.Deposit(req.amount)
		case "balance":
			req.reply <- account.Balance()
		}
	}
}

func run(n, times, initial int) int {
	requests := make(chan request)
	go serve(initial, requests)

	parallel(n, times, func() {
		requests <- request{kind: "deposit", amount: 1}
	})

	reply := make(chan int)
	requests <- request{kind: "balance", reply: reply}
	balance := <-reply
	close(requests)
	return balance
}

func main() {
	fmt.Println("1000 goroutine x 1 回: 期待 2000 実際", run(1000, 1, 1000))
	fmt.Println("4 goroutine x 100000 回: 期待 401000 実際", run(4, 100_000, 1000))
}
