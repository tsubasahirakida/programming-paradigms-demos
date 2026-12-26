// 一部の goroutine だけが止まった場合、実行時はエラーを出さない
package main

import (
	"fmt"
	"runtime"
	"time"
)

func main() {
	deposits := make(chan int)

	// 受け取る相手がいないので、この goroutine はここで止まったままになる
	go func() {
		deposits <- 500
	}()

	time.Sleep(100 * time.Millisecond)
	fmt.Println("main は先へ進む。goroutine の数:", runtime.NumGoroutine())
}
