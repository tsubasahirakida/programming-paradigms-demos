:- initialization(main, main).

% manager(部下, 上司).
manager(suzuki, ito).
manager(tanaka, ito).
manager(sato, suzuki).
manager(takahashi, suzuki).
manager(watanabe, sato).

% superior(X, Y)：Y は X の上にいる人
superior(X, Y) :- manager(X, Y).
superior(X, Y) :- manager(X, Z), superior(Z, Y).

main :-
    findall(Who, superior(watanabe, Who), Bosses),
    format("watanabe の承認経路: ~w~n", [Bosses]),
    findall(Who, superior(Who, suzuki), Members),
    format("経路に suzuki が入る人: ~w~n", [Members]),
    (   superior(watanabe, ito)
    ->  writeln("ito は watanabe の上にいる: はい")
    ;   writeln("ito は watanabe の上にいる: いいえ")
    ),
    (   superior(tanaka, suzuki)
    ->  writeln("suzuki は tanaka の上にいる: はい")
    ;   writeln("suzuki は tanaka の上にいる: いいえ")
    ).
