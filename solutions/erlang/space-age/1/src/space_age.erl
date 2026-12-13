-module(space_age).

-export([age/2]).

-define(MERCURY, 0.2408467).
-define(VENUS, 0.61519726).
-define(EARTH, 1.0).
-define(MARS, 1.8808158).
-define(JUPITER, 11.862615).
-define(SATURN, 29.447498).
-define(URANUS, 84.016846).
-define(NEPTUNE, 164.79132).
-define(EARTH_ORBIT, 31_557_600).

age(Planet, Seconds) ->
    case Planet of
        mercury -> (Seconds / (?EARTH_ORBIT * ?MERCURY));
        venus   -> (Seconds / (?EARTH_ORBIT * ?VENUS));
        earth   -> (Seconds / (?EARTH_ORBIT * ?EARTH));
        mars    -> (Seconds / (?EARTH_ORBIT * ?MARS));
        jupiter -> (Seconds / (?EARTH_ORBIT * ?JUPITER));
        saturn  -> (Seconds / (?EARTH_ORBIT * ?SATURN));
        uranus  -> (Seconds / (?EARTH_ORBIT * ?URANUS));
        neptune -> (Seconds / (?EARTH_ORBIT * ?NEPTUNE))
    end.
