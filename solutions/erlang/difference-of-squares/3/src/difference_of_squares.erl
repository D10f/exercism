-module(difference_of_squares).
-export([difference_of_squares/1, square_of_sum/1, sum_of_squares/1]).


difference_of_squares(Number) ->
    square_of_sum(Number) - sum_of_squares(Number).

% [n(n + 1)] / 2
square_of_sum(Number) ->
    Sum = (Number * (Number + 1)) div 2,
    Sum * Sum.

% [n(n+1)(2n+1)] / 6
sum_of_squares(Number) ->
    (Number * (Number + 1) * (2 * Number + 1)) div 6.
