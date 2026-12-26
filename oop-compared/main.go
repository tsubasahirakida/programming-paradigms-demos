package main

import (
	"fmt"

	"oop-compared/account"
)

// 「この3つのメソッドを持つ」という約束。満たす側は何も宣言しない
type Wallet interface {
	Deposit(amount int) bool
	Withdraw(amount int) bool
	Balance() int
}

// 引き出すたびに手数料 100 がかかる口座。継承はないので、中に口座を持って頼む
type FeeAccount struct {
	base *account.Account
}

func (f FeeAccount) Deposit(amount int) bool { return f.base.Deposit(amount) }

func (f FeeAccount) Withdraw(amount int) bool {
	if amount <= 0 {
		return false
	}
	return f.base.Withdraw(amount + 100)
}

func (f FeeAccount) Balance() int { return f.base.Balance() }

func run(name string, w Wallet) {
	report(name, "deposit", 500, w.Deposit(500), w)
	report(name, "withdraw", 2000, w.Withdraw(2000), w)
	report(name, "withdraw", 300, w.Withdraw(300), w)
}

func report(name, op string, amount int, ok bool, w Wallet) {
	result := "失敗"
	if ok {
		result = "成功"
	}
	fmt.Printf("%s %s %d: %s 残高 %d\n", name, op, amount, result, w.Balance())
}

func main() {
	fmt.Println("--- 口座")
	run("Basic", account.New(1000))
	run("Fee", FeeAccount{base: account.New(1000)})

	fmt.Println("--- 式")
	runExpr()

	fmt.Println("--- 同じ口座を2か所で持つ")
	runShared()
}

// a と b は同じ口座を指す。b で引き出すと、a の残高も変わる
func runShared() {
	a := account.New(1000)
	b := a
	fmt.Println(b.Withdraw(800), a.Balance())
	fmt.Println(a.Withdraw(500), a.Balance())
}
