-module(mindmesh_client).
-export([connect/1, cli/0]).

connect([NodeStr]) ->
    %% Start the local server
    case mindmesh_server:start() of
        {ok, _} ->
            %% Connect to the remote node
            Node = list_to_atom(NodeStr),
            case net_adm:ping(Node) of
                pong ->
                    io:format("Successfully connected to ~p~n", [Node]),
                    cli();
                pang ->
                    io:format("Failed to connect to ~p. Is it running?~n", [Node]),
                    init:stop()
            end;
        {error, {already_started, _}} ->
            io:format("Server already started.~n"),
            cli();
        {error, Reason} ->
            io:format("Error starting server: ~p~n", [Reason]),
            init:stop()
    end.


cli() ->
    cli_loop().

cli_loop() ->
    case io:get_line("[You] Idea: ") of
        eof ->
            ok;
        {error, Reason} ->
            io:format("Error reading input: ~p~n", [Reason]);
        Line ->
            Trimmed = string:trim(Line),
            case Trimmed of
                "" -> cli_loop();
                "exit" -> ok;
                _ ->
                    mindmesh_server:broadcast(Trimmed),
                    cli_loop()
            end
    end.
