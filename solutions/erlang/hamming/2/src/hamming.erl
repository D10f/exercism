-module(hamming).

-export([distance/2]).

distance(S1, S2) when length(S1) /= length(S2) ->
    {error, badarg};

distance(S1, S2)  ->
    lists:foldl(fun(Pair, Sum) ->
        case Pair of
            { X, Y } when X == Y -> Sum;
            _                    -> Sum + 1
        end
    end, 0, lists:zip(S1, S2)).
