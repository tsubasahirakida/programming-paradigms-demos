// 形1：操作はインターフェースのメソッド、種類はクラス
interface Expr {
  eval(): number;
  show(): string;
  count(): number; // 追加：式に出てくる数の個数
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

  count(): number {
    return 1;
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

  count(): number {
    return this.left.count() + this.right.count();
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

  count(): number {
    return this.left.count() + this.right.count();
  }
}

const tree: Expr = new Add(new Num(1), new Mul(new Num(2), new Num(3)));
console.log(tree.eval());
console.log(tree.show());
console.log(tree.count());
