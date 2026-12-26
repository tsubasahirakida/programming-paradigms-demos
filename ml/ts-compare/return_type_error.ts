// これは型エラーになるのが正しい
// 第1章の expr.ts の (2) に sub を足し、evalTree を直し忘れた版
type Tree =
  | { kind: "num"; value: number }
  | { kind: "add"; left: Tree; right: Tree }
  | { kind: "mul"; left: Tree; right: Tree }
  | { kind: "sub"; left: Tree; right: Tree };

export function evalTree(node: Tree): number {
  switch (node.kind) {
    case "num":
      return node.value;
    case "add":
      return evalTree(node.left) + evalTree(node.right);
    case "mul":
      return evalTree(node.left) * evalTree(node.right);
  }
}
