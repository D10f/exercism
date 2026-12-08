-module(rna_transcription).

-export([to_rna/1]).

to_rna(Strand) ->
    to_rna(Strand, []).

to_rna([], Complement) -> lists:reverse(Complement);
to_rna([Head | Tail], Complement) ->
    N = case Head of
        $G -> $C;
        $C -> $G;
        $T -> $A;
        $A -> $U;
        $U -> $A
    end,
    to_rna(Tail, [N | Complement]).