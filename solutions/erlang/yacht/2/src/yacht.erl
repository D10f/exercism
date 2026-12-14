-module(yacht).

-export([score/2]).

score(Dice, Category) -> game_score(lists:sort(Dice), Category).

game_score(Dice, ones)   -> lists:sum([X || X <- Dice, X == 1]);
game_score(Dice, twos)   -> lists:sum([X || X <- Dice, X == 2]);
game_score(Dice, threes) -> lists:sum([X || X <- Dice, X == 3]);
game_score(Dice, fours)  -> lists:sum([X || X <- Dice, X == 4]);
game_score(Dice, fives)  -> lists:sum([X || X <- Dice, X == 5]);
game_score(Dice, sixes)  -> lists:sum([X || X <- Dice, X == 6]);

game_score(Dice, full_house) ->
    case Dice of
        [X, X, X, Y, Y] when X /= Y -> lists:sum(Dice);
        [X, X, Y, Y, Y] when X /= Y -> lists:sum(Dice);
        _                           -> 0
    end;

game_score(Dice, four_of_a_kind) ->
    case Dice of
        [X, X, X, X, _] -> lists:sum(lists:sublist(Dice, 1, 4));
        [_, X, X, X, X] -> lists:sum(lists:sublist(Dice, 2, 4));
        _               -> 0
    end;

game_score(Dice, little_straight) ->
    case Dice of
        [1,2,3,4,5] -> 30;
        _           -> 0
    end;

game_score(Dice, big_straight) ->
    case Dice of
        [2,3,4,5,6] -> 30;
        _           -> 0
    end;

game_score(Dice, choice) ->
    lists:sum(Dice);

game_score(Dice, yacht) ->
    case Dice of
        [X, X, X, X, X] -> 50;
        _               -> 0
    end.