// 題材B：1 + 2 * 3 を木として作り、計算（eval）と文字列化（show）をする

// (1) クラスとメソッド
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

const tree = new Add(new Num(1), new Mul(new Num(2), new Num(3)));
console.log("--- (1) クラス ---");
console.log(tree.eval());
console.log(tree.show());

// (2) 判別可能なユニオンと switch
type Tree =
  | { kind: "num"; value: number }
  | { kind: "add"; left: Tree; right: Tree }
  | { kind: "mul"; left: Tree; right: Tree };

// strict モード（モジュールなど）では eval という名前の関数を宣言できないので、evalTree にする
// クラスのメソッド名には使える
function evalTree(node: Tree): number {
  switch (node.kind) {
    case "num":
      return node.value;
    case "add":
      return evalTree(node.left) + evalTree(node.right);
    case "mul":
      return evalTree(node.left) * evalTree(node.right);
  }
}

function show(node: Tree): string {
  switch (node.kind) {
    case "num":
      return String(node.value);
    case "add":
      return `(${show(node.left)} + ${show(node.right)})`;
    case "mul":
      return `(${show(node.left)} * ${show(node.right)})`;
  }
}

const data: Tree = {
  kind: "add",
  left: { kind: "num", value: 1 },
  right: {
    kind: "mul",
    left: { kind: "num", value: 2 },
    right: { kind: "num", value: 3 },
  },
};
console.log("--- (2) ユニオンと switch ---");
console.log(evalTree(data));
console.log(show(data));
