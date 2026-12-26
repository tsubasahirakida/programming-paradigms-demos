(* 入れ子のパターンで、場合分けが漏れる版 *)
type expr =
  | Num of int
  | Add of expr * expr
  | Sub of expr * expr

(* 足し算を、左右の形で分けて説明する *)
let describe e = match e with
  | Num _ -> "数"
  | Add (Num _, Num _) -> "数と数の足し算"
  | Add (Num _, Add _) -> "数と足し算の足し算"
  | Add (Add _, _) -> "左が足し算の足し算"
  | Add (Sub _, _) -> "左が引き算の足し算"
  | Sub _ -> "引き算"

let () = print_endline (describe (Add (Num 1, Num 2)))
