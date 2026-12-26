% loop_error.pl と同じ規則に、table の宣言を足した版
:- initialization(main, main).
:- table superior/2.

manager(suzuki, ito).
manager(tanaka, ito).
manager(sato, suzuki).
manager(takahashi, suzuki).
manager(watanabe, sato).

superior(X, Y) :- manager(X, Y).
superior(X, Y) :- superior(X, Z), manager(Z, Y).

main :-
    findall(W, superior(watanabe, W), All),
    writeln(All).
