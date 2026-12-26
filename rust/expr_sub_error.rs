// これはコンパイルエラーになるのが正しい
// Sub を足して、eval は直したが show を直し忘れた
enum Expr {
    Num(i64),
    Add(Box<Expr>, Box<Expr>),
    Mul(Box<Expr>, Box<Expr>),
    Sub(Box<Expr>, Box<Expr>),
}

fn eval(expr: &Expr) -> i64 {
    match expr {
        Expr::Num(n) => *n,
        Expr::Add(l, r) => eval(l) + eval(r),
        Expr::Mul(l, r) => eval(l) * eval(r),
        Expr::Sub(l, r) => eval(l) - eval(r),
    }
}

fn show(expr: &Expr) -> String {
    match expr {
        Expr::Num(n) => n.to_string(),
        Expr::Add(l, r) => format!("({} + {})", show(l), show(r)),
        Expr::Mul(l, r) => format!("({} * {})", show(l), show(r)),
    }
}

fn main() {
    let tree = Expr::Sub(Box::new(Expr::Num(7)), Box::new(Expr::Num(2)));
    println!("{}", eval(&tree));
    println!("{}", show(&tree));
}
