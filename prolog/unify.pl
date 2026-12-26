:- initialization(main, main).

% = は「両側を同じ形にできるか」を試す
main :-
    (   manager(X, suzuki) = manager(sato, suzuki)
    ->  format("1: X = ~w~n", [X])
    ;   writeln("1: いいえ")
    ),
    (   manager(_, suzuki) = manager(tanaka, ito)
    ->  writeln("2: はい")
    ;   writeln("2: いいえ")
    ),
    (   add(num(1), R) = add(L, num(2))
    ->  format("3: L = ~w, R = ~w~n", [L, R])
    ;   writeln("3: いいえ")
    ),
    V = 1 + 2,
    format("4: V = ~w~n", [V]),
    W is 1 + 2,
    format("5: W = ~w~n", [W]).
