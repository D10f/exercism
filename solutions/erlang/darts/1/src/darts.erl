-module(darts).

-export([score/2]).

distance(X1, Y1, X2, Y2) ->
    S1 = math:pow(X2 - X1, 2),
    S2 = math:pow(Y2 - Y1, 2),
    math:sqrt(S1 + S2).

score(X, Y) ->
    case distance(X, Y, 0, 0) of
        N when N =< 1  -> 10;
        N when N =< 5  ->  5;
        N when N =< 10 ->  1;
        _              ->  0
    end.
    
