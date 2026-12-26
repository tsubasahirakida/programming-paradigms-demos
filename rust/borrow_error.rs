// これはコンパイルエラーになるのが正しい
fn main() {
    let mut history = vec![500, -300];
    let first = &history[0]; // 読む貸し出し
    history.push(-100); // 書き換える貸し出し
    println!("最初の操作: {first}");
}
