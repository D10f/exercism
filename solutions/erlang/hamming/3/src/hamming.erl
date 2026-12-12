-module(hamming).

-export([distance/2]).

distance([], []) -> 0;

distance(S1, S2) when length(S1) /= length(S2) ->
    {error, badarg};

distance(S1, S2) -> distance(S1, S2, 0).

distance([], [], Acc) -> Acc;

distance([H|T1], [H|T2], Acc) ->
    distance(T1, T2, Acc);

distance([H1|T1], [H2|T2], Acc) ->
    distance(T1, T2, Acc + 1).