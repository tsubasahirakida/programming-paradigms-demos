// 形1：操作はインターフェースのメソッド、種類はクラス
interface Expr {
  eval(): number;
  show(): string;
}

class Num implements Expr {
  value: number;

  constructor(value: number) {
    this.value = value;
  }

  eval(): number {
    return this.value;
  }

  show(): string {
    return String(this.value);
  }
}

class Add implements Expr {
  left: Expr;
  right: Expr;

  constructor(left: Expr, right: Expr) {
    this.left = left;
    this.right = right;
  }

  eval(): number {
    return this.left.eval() + this.right.eval();
  }

  show(): string {
    return `(${this.left.show()} + ${this.right.show()})`;
  }
}

class Mul implements Expr {
  left: Expr;
  right: Expr;

  constructor(left: Expr, right: Expr) {
    this.left = left;
    this.right = right;
  }

  eval(): number {
    return this.left.eval() * this.right.eval();
  }

  show(): string {
    return `(${this.left.show()} * ${this.right.show()})`;
  }
}

// 追加：新しい種類は、新しいクラスを1つ書く
class Sub implements Expr {
  left: Expr;
  right: Expr;

  constructor(left: Expr, right: Expr) {
    this.left = left;
    this.right = right;
  }

  eval(): number {
    return this.left.eval() - this.right.eval();
  }

  show(): string {
    return `(${this.left.show()} - ${this.right.show()})`;
  }
}

const tree: Expr = new Add(new Num(1), new Mul(new Num(2), new Num(3)));
console.log(tree.eval());
console.log(tree.show());

const minus: Expr = new Sub(new Num(7), new Num(2));
console.log(minus.eval());
console.log(minus.show());
