-module(triangle).

-export([kind/3]).

kind(A, B, C) when
    A =< 0.0;
    B =< 0.0;
    C =< 0.0 ->
    { error, "all side lengths must be positive" };

kind(A, B, C) when
    A + B < C;
    B + C < A;
    C + A < B ->
    { error, "side lengths violate triangle inequality" };

kind(A, A, A) -> equilateral;
kind(A, A, B) -> isosceles;
kind(A, B, B) -> isosceles;
kind(A, B, A) -> isosceles;
kind(A, B, C) -> scalene.