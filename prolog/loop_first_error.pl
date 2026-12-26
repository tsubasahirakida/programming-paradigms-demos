% 自分を呼ぶ規則を上に置いた版。答えが1件も出ずに終わるのが正しい
:- initialization(main, main).

:- set_prolog_flag(stack_limit, 16_000_000).

manager(suzuki, ito).
manager(tanaka, ito).
manager(sato, suzuki).
manager(takahashi, suzuki).
manager(watanabe, sato).

superior(X, Y) :- superior(X, Z), manager(Z, Y).
superior(X, Y) :- manager(X, Y).

main :-
    writeln("最初の1件:"),
    call_with_time_limit(10, once(superior(watanabe, Who))),
    format("  ~w~n", [Who]).
