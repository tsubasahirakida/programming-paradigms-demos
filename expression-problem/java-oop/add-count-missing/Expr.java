// 形1（オブジェクト指向）：操作はインターフェースのメソッド、種類はクラス
interface Expr {
    int eval();

    String show();

    int count(); // 追加：式に出てくる数の個数
}
