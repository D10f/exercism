-module(square_root).

-export([square_root/1]).

square_root(Radicand) ->
    {_,V} = lists:search(fun(X) -> X * X == Radicand end, lists:seq(0, Radicand div 2 + 1)),
    V.