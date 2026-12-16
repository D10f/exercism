-module(diamond).

-export([rows/1]).

rows(Letter) ->
    Ascii = hd(Letter),
    Height = Ascii - $A + 1,
    Width = 2 * Height - 1,
    Letters = lists:seq($A, Ascii),
    Ascending  = [print_row(L, Width, 0, []) || L <- Letters],
    Descending = lists:reverse(lists:sublist(Ascending, length(Letters) - 1)),
    Ascending ++ Descending.

print_row(_, Width, Idx, Str) when Width == Idx -> Str;
print_row(Letter, Width, Idx, Str) ->
    Distance = Letter - $A,
    Mid = Width div 2,
    case Idx of
        X when Idx == Mid - Distance ->
            print_row(Letter, Width, Idx + 1, [Letter | Str]);
        
        X when Idx == Mid + Distance ->
            print_row(Letter, Width, Idx + 1, [Letter | Str]);
        
        _  ->
            print_row(Letter, Width, Idx + 1, [32 | Str]) % 32 is ASCII for space char
    end.
