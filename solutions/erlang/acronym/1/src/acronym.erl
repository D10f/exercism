-module(acronym).

-export([abbreviate/1]).

abbreviate(Phrase) -> abbreviate(Phrase, [], '').

abbreviate([], Acronym, Acc) ->
    case Acc of
        '' -> lists:reverse(string:uppercase(Acronym));
        _  -> lists:reverse(string:uppercase([Acc | Acronym]))
    end;

abbreviate([Head|Tail], Acronym, '') ->
    case Head of
        Head when (Head >= $A andalso Head =< $Z);
                  (Head >= $a andalso Head =< $z) ->
            abbreviate(Tail, Acronym, Head);
        _ ->
            abbreviate(Tail, Acronym, '')
    end;

abbreviate([Head|Tail], Acronym, Acc) ->
    case Head of
        Head when (Head == $\s orelse Head == $-) ->
            abbreviate(Tail, [Acc|Acronym], '');
        _ ->
            abbreviate(Tail, Acronym, Acc)
    end.