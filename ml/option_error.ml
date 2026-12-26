(* これはエラーになるのが正しい *)
let balances = [ (1, 1200); (2, 500) ]

let total = List.assoc_opt 1 balances + 500
