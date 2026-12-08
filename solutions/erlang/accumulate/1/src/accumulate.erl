-module(accumulate).
-export([accumulate/2]).

-spec accumulate(fun((A) -> B), list(A)) -> list(B).

accumulate(Fn, List) ->
    accumulate(Fn, List, []).

accumulate(_, [], Output) -> lists:reverse(Output);
accumulate(Fn, Input, Output) ->
    [Head | Tail] = Input,
    Result = Fn(Head),
    accumulate(Fn, Tail, [Result | Output]).
