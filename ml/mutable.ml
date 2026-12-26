(* mutable を付けたフィールドだけ、書き換えられる *)
type account = { mutable balance : int }

let account = { balance = 1000 }

let () =
  account.balance <- account.balance + 500;
  Printf.printf "%d\n" account.balance;
  account.balance <- -500;
  Printf.printf "%d\n" account.balance
