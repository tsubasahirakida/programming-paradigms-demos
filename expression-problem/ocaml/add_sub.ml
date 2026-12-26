(* 形2：種類を型に並べ、操作は関数にする（第13章の expr.ml と同じ） *)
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
  | Sub (l, r) -> "(" ^ show l ^ " - " ^ show r ^ ")"

let tree = Add (Num 1, Mul (Num 2, Num 3))

let () =
  print_endline (string_of_int (eval tree));
  print_endline (show tree);
  let sub = Sub (Num 7, Num 2) in
  print_endline (string_of_int (eval sub));
  print_endline (show sub)
