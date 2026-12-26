// これは実行時エラーになるのが正しい：受け取る相手がいないチャネルに送る
package main

import "fmt"

func main() {
	deposits := make(chan int)
	deposits <- 500
	fmt.Println("この行には来ない", <-deposits)
}
