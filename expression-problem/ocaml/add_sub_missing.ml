(* これは警告が出るのが正しい。型に Sub を足しただけで、関数は直していない *)
type expr =
  | Num of int
  | Add of expr * expr
  | Mul of expr * expr
  | Sub of expr * expr

let rec eval e = match e with
  | Num n -> n
  | Add (l, r) -> eval l + eval r
  | Mul (l, r) -> eval l * eval r

let rec show e = match e with
  | Num n -> string_of_int n
  | Add (l, r) -> "(" ^ show l ^ " + " ^ show r ^ ")"
  | Mul (l, r) -> "(" ^ show l ^ " * " ^ show r ^ ")"

let tree = Add (Num 1, Mul (Num 2, Num 3))

let () =
  print_endline (string_of_int (eval tree));
  print_endline (show tree)
