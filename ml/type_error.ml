(* これはエラーになるのが正しい *)
let add_fee balance = balance + 100

let () = print_endline "start"

let total = add_fee "1000"
