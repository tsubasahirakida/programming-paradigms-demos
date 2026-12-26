import java.util.List;

// 題材A：書き換えない口座と、操作の列の畳み込み
class Main {
    static Result deposit(Account account, int amount) {
        if (amount <= 0) {
            return new Err("金額が 0 以下");
        }
        return new Ok(new Account(account.balance() + amount));
    }

    static Result withdraw(Account account, int amount) {
        if (amount <= 0) {
            return new Err("金額が 0 以下");
        }
        if (amount > account.balance()) {
            return new Err("残高が足りない");
        }
        return new Ok(new Account(account.balance() - amount));
    }

    // 「今の口座と操作」を受け取り、次の口座を返す
    static Account apply(Account account, Op op) {
        Result result = switch (op) {
            case Deposit(int amount) -> deposit(account, amount);
            case Withdraw(int amount) -> withdraw(account, amount);
        };
        return switch (result) {
            case Ok(Account next) -> {
                System.out.println("成功 残高 " + next.balance());
                yield next;
            }
            case Err(String reason) -> {
                System.out.println("失敗（" + reason + "） 残高 " + account.balance());
                yield account;
            }
        };
    }

    public static void main(String[] args) {
        List<Op> ops = List.of(new Deposit(500), new Withdraw(2000), new Withdraw(300));

        Account first = new Account(1000);
        Account last = first;
        for (Op op : ops) {
            last = apply(last, op);
        }
        System.out.println("最後の残高 " + last.balance() + "（最初の口座は " + first.balance() + " のまま）");

        // filter と map：出金しようとした金額の一覧
        List<Integer> tried = ops.stream()
                .filter(op -> op instanceof Withdraw)
                .map(op -> ((Withdraw) op).amount())
                .toList();
        System.out.println(tried);
    }
}

record Account(int balance) {
}

sealed interface Op permits Deposit, Withdraw {
}

record Deposit(int amount) implements Op {
}

record Withdraw(int amount) implements Op {
}

sealed interface Result permits Ok, Err {
}

record Ok(Account account) implements Result {
}

record Err(String reason) implements Result {
}
