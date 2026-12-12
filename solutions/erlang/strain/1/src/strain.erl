-module(strain).

-export([keep/2, discard/2]).


keep(Fn, List) ->
    keep(Fn, List, []).

keep(_, [], Acc) -> lists:reverse(Acc);
keep(Fn, [H|T], Acc) ->
    case Fn(H) of
        true  -> keep(Fn, T, [H|Acc]);
        false -> keep(Fn, T, Acc)
    end.


discard(Fn, List) ->
    discard(Fn, List, []).

discard(_, [], Acc) -> lists:reverse(Acc);
discard(Fn, [H|T], Acc) ->
    case Fn(H) of
        true  -> discard(Fn, T, Acc);
        false -> discard(Fn, T, [H|Acc])
    end.
