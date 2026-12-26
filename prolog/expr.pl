:- initialization(main, main).

eval(num(N), N).
eval(add(L, R), V) :- eval(L, A), eval(R, B), V is A + B.
eval(mul(L, R), V) :- eval(L, A), eval(R, B), V is A * B.

show(num(N), S) :-
    format(string(S), "~w", [N]).
show(add(L, R), S) :-
    show(L, A), show(R, B),
    format(string(S), "(~w + ~w)", [A, B]).
show(mul(L, R), S) :-
    show(L, A), show(R, B),
    format(string(S), "(~w * ~w)", [A, B]).

main :-
    Tree = add(num(1), mul(num(2), num(3))),
    eval(Tree, V),
    writeln(V),
    show(Tree, S),
    writeln(S).
