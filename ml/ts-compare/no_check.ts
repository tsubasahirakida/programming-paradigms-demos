// sub を直し忘れているが、型エラーにならない2つの形
type Tree =
  | { kind: "num"; value: number }
  | { kind: "add"; left: Tree; right: Tree }
  | { kind: "mul"; left: Tree; right: Tree }
  | { kind: "sub"; left: Tree; right: Tree };

// 値を返さない switch
export function printKind(node: Tree): void {
  switch (node.kind) {
    case "num":
      console.log("数");
      break;
    case "add":
      console.log("足し算");
      break;
    case "mul":
      console.log("掛け算");
      break;
  }
}

// 戻り値の型を書いていない関数
export function symbolOf(node: Tree) {
  switch (node.kind) {
    case "num":
      return "";
    case "add":
      return "+";
    case "mul":
      return "*";
  }
}
