-module(isbn_verifier).
-export([is_valid/1]).

is_valid(Isbn) ->
    is_valid(Isbn, 10, 0).

is_valid([], 0, Acc) ->
    Acc rem 11 == 0;

is_valid([_], 0, _) -> false;
is_valid([ ], _, _) -> false;


is_valid([Head|Tail], Idx, Acc) ->
    case Head of
        X when X >= $0, X =< $9 ->
            is_valid(Tail, Idx - 1, Acc + (X - $0) * Idx);

        X when X == $X ->
            is_valid(Tail, Idx - 1, Acc + 10);

        X when X == $- ->
            is_valid(Tail, Idx, Acc);

        _ -> false

    end.