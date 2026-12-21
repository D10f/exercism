-module(difference_of_squares).
-import(lists, [sum/1, seq/2]).
-import(math, [pow/2]).
-export([difference_of_squares/1, square_of_sum/1, sum_of_squares/1]).


difference_of_squares(Number) ->
    square_of_sum(Number) - sum_of_squares(Number).

square_of_sum(Number) ->
    trunc(pow(sum(seq(1, Number)), 2)).

% [n(n+1)(2n+1)] / 6
sum_of_squares(Number) ->
    (Number * (Number + 1) * (2 * Number + 1)) div 6.
