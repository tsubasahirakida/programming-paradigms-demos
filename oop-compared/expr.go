package main

import (
	"fmt"
	"strconv"
)

// 題材B：式の評価。「Eval と Show を持つ」という約束
type Expr interface {
	Eval() int
	Show() string
}

// どの型にも implements にあたる記述はない
type Num struct{ value int }

func (n Num) Eval() int    { return n.value }
func (n Num) Show() string { return strconv.Itoa(n.value) }

type Add struct{ left, right Expr }

func (a Add) Eval() int    { return a.left.Eval() + a.right.Eval() }
func (a Add) Show() string { return "(" + a.left.Show() + " + " + a.right.Show() + ")" }

type Mul struct{ left, right Expr }

func (m Mul) Eval() int    { return m.left.Eval() * m.right.Eval() }
func (m Mul) Show() string { return "(" + m.left.Show() + " * " + m.right.Show() + ")" }

// Expr のことを知らずに書いた型。メソッドの形がそろっているので Expr として渡せる
type Literal int

func (l Literal) Eval() int    { return int(l) }
func (l Literal) Show() string { return strconv.Itoa(int(l)) }

func printExpr(e Expr) {
	fmt.Println(e.Show(), "=", e.Eval())
}

func runExpr() {
	tree := Add{Num{1}, Mul{Num{2}, Num{3}}}
	fmt.Println(tree.Eval())
	fmt.Println(tree.Show())
	printExpr(Literal(5))
}
