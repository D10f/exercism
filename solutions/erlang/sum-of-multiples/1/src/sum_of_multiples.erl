-module(sum_of_multiples).

-export([sum/2]).


sum(Factors, Limit) ->
    Items = lists:foldl(fun(X, Acc) -> Acc ++ factors_of(X, Limit) end, [], Factors),
    lists:sum(lists:usort(Items)).

factors_of(Num, Limit) ->
    [X || X <- lists:seq(1, Limit - 1), X rem Num == 0].