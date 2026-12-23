-module(sum_of_multiples).
-import(lists, [map/2, seq/2, sum/1, umerge/1]).
-export([sum/2]).

sum(Factors, Limit) ->
    sum(umerge(map(fun(F) -> factors_of(F, Limit) end, Factors))).

factors_of(Num, Limit) ->
    [X || X <- seq(1, Limit - 1), X rem Num == 0].
