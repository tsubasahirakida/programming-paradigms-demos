// 1つの約束 Expr を、TypeScript の3通りの作り方で満たす
interface Expr {
  eval(): number;
  show(): string;
}

// (1) クラス。implements は書いても書かなくてもよい
class Num {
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

// (2) クラスなしのオブジェクト。形がそろっていれば Expr
const two = {
  eval: () => 2,
  show: () => "2",
};

// (3) プロトタイプに操作を置き、値だけを持つオブジェクトをつなぐ
const proto = {
  eval(this: { value: number }): number {
    return this.value;
  },
  show(this: { value: number }): string {
    return String(this.value);
  },
};
const three: Expr = Object.assign(Object.create(proto), { value: 3 });

const list: Expr[] = [new Num(1), two, three];
for (const e of list) {
  console.log(e.show(), "=", e.eval());
}
