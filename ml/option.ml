(* 口座番号と残高の組のリスト *)
let balances = [ (1, 1200); (2, 500) ]

let describe id =
  match List.assoc_opt id balances with
  | Some balance -> Printf.sprintf "口座 %d: %d" id balance
  | None -> Printf.sprintf "口座 %d: ない" id

let () =
  print_endline (describe 1);
  print_endline (describe 3)
