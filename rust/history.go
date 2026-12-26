package main

import "fmt"

func main() {
	history := []int{500, -300}
	first := &history[0] // 要素の場所を覚えておく

	history = append(history, -100) // 配列を伸ばす
	history[0] = 999

	fmt.Println("first:", *first)
	fmt.Println("history[0]:", history[0])
}
