-module(armstrong_numbers).

-export([is_armstrong_number/1]).

is_armstrong_number(Number) ->
    Digits = get_digits(Number),
    Result = lists:sum([math:pow(X, length(Digits)) || X <- Digits]),
    trunc(Result) == Number.

get_digits(Number) ->
    get_digits(Number, []).

get_digits(0, Acc) -> Acc;

get_digits(Number, Acc) ->
    Mod = Number rem 10,
    Num = Number div 10,
    get_digits(Num, [Mod|Acc]).
