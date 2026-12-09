-module(raindrops).

-export([convert/1]).

convert(Number) ->
    Result = lists:foldl(fun(X, R) ->
        case Number rem X of
            0 when X =:= 3 -> R ++ "Pling";
            0 when X =:= 5 -> R ++ "Plang";
            0 when X =:= 7 -> R ++ "Plong";
            _              -> R
        end
    end, "", [3,5,7]),

    if
        Result == [] -> integer_to_list(Number);
        true         -> Result
    end.
