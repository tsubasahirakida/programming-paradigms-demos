:- initialization(main, main).

% join(前, 後ろ, つないだもの)
join([], Ys, Ys).
join([H|T], Ys, [H|R]) :- join(T, Ys, R).

main :-
    join([1, 2], [3], Joined),
    format("つなぐ: ~w~n", [Joined]),
    join(Front, [3], [1, 2, 3]),
    format("前を求める: ~w~n", [Front]),
    writeln("分け方を全部:"),
    forall(join(X, Y, [1, 2, 3]),
           format("  ~w + ~w~n", [X, Y])).
