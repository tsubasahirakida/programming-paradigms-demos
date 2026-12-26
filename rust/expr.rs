enum Expr {
    Num(i64),
    Add(Box<Expr>, Box<Expr>),
    Mul(Box<Expr>, Box<Expr>),
}

fn eval(expr: &Expr) -> i64 {
    match expr {
        Expr::Num(n) => *n,
        Expr::Add(l, r) => eval(l) + eval(r),
        Expr::Mul(l, r) => eval(l) * eval(r),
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
    let tree = Expr::Add(
        Box::new(Expr::Num(1)),
        Box::new(Expr::Mul(
            Box::new(Expr::Num(2)),
            Box::new(Expr::Num(3)),
        )),
    );
    println!("{}", eval(&tree));
    println!("{}", show(&tree));
}
