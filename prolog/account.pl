:- initialization(main, main).

% apply_op(操作, 前の残高, 後の残高)
apply_op(deposit(N), B0, B) :- N > 0, B is B0 + N.
apply_op(withdraw(N), B0, B) :- N > 0, N =< B0, B is B0 - N.

% run(操作のリスト, 最初の残高, 最後の残高)
run([], B, B).
run([Op|Ops], B0, B) :-
    (   apply_op(Op, B0, B1)
    ->  format("成功 ~w 残高 ~w~n", [Op, B1])
    ;   B1 = B0,
        format("失敗 ~w 残高 ~w~n", [Op, B1])
    ),
    run(Ops, B1, B).

main :-
    run([deposit(500), withdraw(2000), withdraw(300)], 1000, Last),
    format("最後の残高 ~w~n", [Last]).
