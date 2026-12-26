% 規則の中で先に自分を呼ぶ版。スタックがあふれて終わるのが正しい
:- initialization(main, main).

% すぐに終わらせるため、使えるスタックを小さくする
:- set_prolog_flag(stack_limit, 16_000_000).

manager(suzuki, ito).
manager(tanaka, ito).
manager(sato, suzuki).
manager(takahashi, suzuki).
manager(watanabe, sato).

superior(X, Y) :- manager(X, Y).
superior(X, Y) :- superior(X, Z), manager(Z, Y).

main :-
    writeln("最初の3件:"),
    forall(limit(3, superior(watanabe, Who)),
           format("  ~w~n", [Who])),
    writeln("全部を集める:"),
    call_with_time_limit(10, findall(W, superior(watanabe, W), All)),
    writeln(All).
