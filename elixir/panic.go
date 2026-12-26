// 比較用：Go では、1つの goroutine の panic がプログラム全体を終わらせる
// これは実行時エラーになるのが正しい
package main

import (
	"fmt"
	"time"
)

func main() {
	go func() {
		panic("口座の goroutine で失敗")
	}()

	time.Sleep(100 * time.Millisecond)
	fmt.Println("この行には来ない")
}
