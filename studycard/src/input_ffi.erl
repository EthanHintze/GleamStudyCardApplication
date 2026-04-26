-module(input_ffi).
-export([get_line/0]).

get_line() ->
    case io:get_line("") of
        eof -> <<"">>;
        {error, _} -> <<"">>;
        Line -> list_to_binary(string:trim(Line, trailing, "\n"))
    end.