-module(sum_of_multiples).
-import(lists, [seq/2, sum/1, umerge/1]).
-export([sum/2]).

sum(Factors, Limit) ->
    Lists = [factors_of(F, Limit) || F <- Factors],
    sum(umerge(Lists)).

factors_of(Num, Limit) ->
    [X || X <- seq(1, Limit - 1), X rem Num == 0].
