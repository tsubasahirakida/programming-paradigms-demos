// 候補を作る側：function* は、求められるたびに次の値を1つ返す
function* iterate(f, x) {
  while (true) {
    yield x;
    x = f(x);
  }
}

// どこまで使うかを決める側
function within(eps, values) {
  let previous;
  for (const value of values) {
    if (previous !== undefined && Math.abs(previous - value) <= eps) {
      return value;
    }
    previous = value;
  }
}

const next = (n) => (x) => (x + n / x) / 2;

console.log(iterate(next(2), 1).take(5).toArray());
console.log(within(0.000001, iterate(next(2), 1)));
