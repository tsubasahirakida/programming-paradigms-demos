// これは型エラーになるのが正しい
// 値を返さない switch でも、never への代入で漏れが分かる
type Tree =
  | { kind: "num"; value: number }
  | { kind: "add"; left: Tree; right: Tree }
  | { kind: "mul"; left: Tree; right: Tree }
  | { kind: "sub"; left: Tree; right: Tree };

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
    default: {
      const unreachable: never = node;
      console.log(unreachable);
    }
  }
}
