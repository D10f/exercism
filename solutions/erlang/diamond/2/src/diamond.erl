-module(diamond).

-export([rows/1]).

rows([ Letter ]) ->
    HalfRows = [pad(L, Letter - L, L - $A) || L <- lists:seq($A, Letter)],
    FullRows = [mirror(X) || X <- HalfRows],
    mirror(FullRows).

pad(Letter, Left, Right) ->
    lists:duplicate(Left, $\s) ++ [Letter | lists:duplicate(Right, $\s)].

mirror(List) ->
    List ++ lt(lists:reverse(List)).

lt([_ | Tail]) -> Tail.