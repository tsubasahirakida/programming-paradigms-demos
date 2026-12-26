// _ の枝があると、Sub を直し忘れてもコンパイルが通る
enum Expr {
    Num(i64),
    Sub(Box<Expr>, Box<Expr>),
}

fn eval(expr: &Expr) -> i64 {
    match expr {
        Expr::Num(n) => *n,
        Expr::Sub(l, r) => eval(l) - eval(r),
    }
}

fn show(expr: &Expr) -> String {
    match expr {
        Expr::Num(n) => n.to_string(),
        _ => String::from("?"), // 「残りはここ」
    }
}

fn main() {
    let tree = Expr::Sub(Box::new(Expr::Num(7)), Box::new(Expr::Num(2)));
    println!("{}", eval(&tree));
    println!("{}", show(&tree));
}
