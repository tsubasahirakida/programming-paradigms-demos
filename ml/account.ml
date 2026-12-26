type account = { balance : int }

type op =
  | Deposit of int
  | Withdraw of int

(* 成功なら新しい口座、失敗なら理由を返す *)
let deposit account amount =
  if amount <= 0 then Error "金額が 0 以下"
  else Ok { balance = account.balance + amount }

let withdraw account amount =
  if amount <= 0 then Error "金額が 0 以下"
  else if amount > account.balance then Error "残高が足りない"
  else Ok { balance = account.balance - amount }

let apply account op =
  let result =
    match op with
    | Deposit n -> deposit account n
    | Withdraw n -> withdraw account n
  in
  match result with
  | Ok next ->
    Printf.printf "成功 残高 %d\n" next.balance;
    next
  | Error reason ->
    Printf.printf "失敗（%s） 残高 %d\n" reason account.balance;
    account

let ops = [ Deposit 500; Withdraw 2000; Withdraw 300 ]

let () =
  let first = { balance = 1000 } in
  let last = List.fold_left apply first ops in
  Printf.printf "最後の残高 %d（最初の口座は %d のまま）\n" last.balance first.balance
