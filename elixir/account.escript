#!/usr/bin/env escript
%% account.exs の口座を Erlang で書いた版（入金だけ）

loop(Balance) ->
    receive
        {deposit, Amount, From} when Amount > 0 ->
            From ! {ok, Balance + Amount},
            loop(Balance + Amount)
    end.

main(_) ->
    Account = spawn(fun() -> loop(1000) end),
    Account ! {deposit, 500, self()},
    receive
        {ok, Balance} -> io:format("deposit 500: ~p~n", [Balance])
    end.
