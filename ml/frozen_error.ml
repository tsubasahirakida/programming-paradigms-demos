(* これはエラーになるのが正しい *)
type account = { balance : int }

let account = { balance = 1000 }

let () = account.balance <- -500
