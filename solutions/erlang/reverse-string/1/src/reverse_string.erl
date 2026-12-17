-module(reverse_string).

-export([reverse/1]).

reverse(String) ->
    reverse(String, []).

reverse([], Acc) -> Acc;
reverse([Head|Tail], Acc) -> reverse(Tail, [Head | Acc]).
    
