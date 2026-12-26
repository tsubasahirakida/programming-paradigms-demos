// 口座を扱う担当を作っても、口座の場所を持っていれば直接書き換えられる
// コンパイルは通り、結果がずれる
package main

import (
	"fmt"
	"sync"
)

func main() {
	account := New(1000)

	// 担当：チャネルで受けた金額を入金する
	deposits := make(chan int)
	done := make(chan struct{})
	go func() {
		for amount := range deposits {
			account.Deposit(amount)
		}
		close(done)
	}()

	var wg sync.WaitGroup
	// 2つの goroutine は、担当に頼む
	wg.Go(func() {
		parallel(2, 100_000, func() { deposits <- 1 })
	})
	// 2つの goroutine は、直接書き換える
	wg.Go(func() {
		parallel(2, 100_000, func() { account.Deposit(1) })
	})
	wg.Wait()
	close(deposits)
	<-done

	fmt.Println("期待 401000 実際", account.Balance())
}
