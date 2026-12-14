-module(yacht).

-export([score/2]).

all_equal([First|Rest]) ->
    lists:all(fun(X) -> X == First end, Rest).

score(Dice, ones)   -> lists:sum([X || X <- Dice, X == 1]);
score(Dice, twos)   -> lists:sum([X || X <- Dice, X == 2]);
score(Dice, threes) -> lists:sum([X || X <- Dice, X == 3]);
score(Dice, fours)  -> lists:sum([X || X <- Dice, X == 4]);
score(Dice, fives)  -> lists:sum([X || X <- Dice, X == 5]);
score(Dice, sixes)  -> lists:sum([X || X <- Dice, X == 6]);

score(Dice, full_house) ->
    case lists:sort(Dice) of
        [X, X, Y, Y, Y] when X /= Y -> lists:sum(Dice);
        [X, X, X, Y, Y] when X /= Y -> lists:sum(Dice);
        _ -> 0
    end;

score(Dice, four_of_a_kind)  ->
    Sorted = lists:sort(Dice),
    case Sorted of
        [X, X, X, X, _] -> lists:sum(lists:sublist(Sorted, 4));
        [_, X, X, X, X] -> lists:sum(lists:sublist(Sorted, 2, 4));
        _ -> 0
    end;

score(Dice, little_straight) -> 
    case lists:sort(Dice) of
        [1,2,3,4,5] -> 30;
        _ -> 0
    end;

score(Dice, big_straight) -> 
    case lists:sort(Dice) of
        [2,3,4,5,6] -> 30;
        _ -> 0
    end;

score(Dice, choice) -> lists:sum(Dice);

score([X, X, X, X, X], yacht) -> 50;
score(_, yacht) -> 0.
