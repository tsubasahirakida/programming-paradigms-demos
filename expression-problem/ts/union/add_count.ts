// 形2：種類はユニオン型、操作は関数
type Tree =
  | { kind: "num"; value: number }
  | { kind: "add"; left: Tree; right: Tree }
  | { kind: "mul"; left: Tree; right: Tree };

// 漏れた種類があれば、型検査がここでエラーにする
function assertNever(node: never): never {
  throw new Error(`unknown node: ${JSON.stringify(node)}`);
}

function evalTree(node: Tree): number {
  switch (node.kind) {
    case "num":
      return node.value;
    case "add":
      return evalTree(node.left) + evalTree(node.right);
    case "mul":
      return evalTree(node.left) * evalTree(node.right);
    default:
      return assertNever(node);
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
    default:
      return assertNever(node);
  }
}

// 追加：新しい操作は、関数を1つ書く
function count(node: Tree): number {
  switch (node.kind) {
    case "num":
      return 1;
    case "add":
      return count(node.left) + count(node.right);
    case "mul":
      return count(node.left) + count(node.right);
    default:
      return assertNever(node);
  }
}

const num = (value: number): Tree => ({ kind: "num", value });
const tree: Tree = {
  kind: "add",
  left: num(1),
  right: { kind: "mul", left: num(2), right: num(3) },
};
console.log(evalTree(tree));
console.log(show(tree));
console.log(count(tree));
