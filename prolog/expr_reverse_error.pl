% 逆向きに聞くと、途中でエラーになるのが正しい
:- initialization(main, main).

eval(num(N), N).
eval(add(L, R), V) :- eval(L, A), eval(R, B), V is A + B.
eval(mul(L, R), V) :- eval(L, A), eval(R, B), V is A * B.

% 「計算すると 7 になる式は？」
main :-
    forall(limit(3, eval(E, 7)),
           ( print(E), nl )).
