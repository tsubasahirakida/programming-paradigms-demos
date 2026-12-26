(* show に _ の枝を足した版。警告が出なくなる *)
type expr =
  | Num of int
  | Add of expr * expr
  | Mul of expr * expr
  | Sub of expr * expr

let rec eval e = match e with
  | Num n -> n
  | Add (l, r) -> eval l + eval r
  | Mul (l, r) -> eval l * eval r
  | Sub (l, r) -> eval l - eval r

let rec show e = match e with
  | Num n -> string_of_int n
  | Add (l, r) -> "(" ^ show l ^ " + " ^ show r ^ ")"
  | Mul (l, r) -> "(" ^ show l ^ " * " ^ show r ^ ")"
  | _ -> "?"

let tree = Sub (Num 7, Num 2)

let () =
  print_endline (string_of_int (eval tree));
  print_endline (show tree)
