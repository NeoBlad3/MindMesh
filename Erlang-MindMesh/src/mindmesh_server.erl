-module(mindmesh_server).
-behaviour(gen_server).

-export([start_link/0, stop/0, broadcast/1, start/0]).
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

-define(SERVER, ?MODULE).

-record(state, {nodes :: list()}).

start() ->
    erlang:set_cookie(node(), mindmesh),
    start_link().

start_link() ->
    gen_server:start_link({local, ?SERVER}, ?MODULE, [], []).

stop() ->
    gen_server:call(?SERVER, stop).

broadcast(Message) ->
    gen_server:cast(?SERVER, {broadcast, Message}).

init([]) ->
    erlang:monitor(node, self()),
    {ok, #state{nodes = lists:sort([node() | nodes()])}}.

handle_call(stop, _From, State) ->
    {stop, normal, ok, State};
handle_call(_Request, _From, State) ->
    {reply, ok, State}.

handle_cast({broadcast, Message}, State = #state{nodes = Nodes}) ->
    OtherNodes = Nodes -- [node()],
    lists:foreach(fun(Node) ->
        {?MODULE, Node} ! {idea, Message}
    end, OtherNodes),
    {noreply, State};
handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info({nodeup, Node, _}, State) ->
    io:format("Node ~p connected.~n", [Node]),
    {noreply, State#state{nodes = lists:usort([Node | State#state.nodes])}};
handle_info({nodedown, Node, _}, State) ->
    io:format("Node ~p disconnected.~n", [Node]),
    {noreply, State#state{nodes = State#state.nodes -- [Node]}};
handle_info({idea, Message}, State) ->
    io:format("Received idea: ~s~n", [Message]),
    MutatedMessage = mindmesh_mutator:mutate(Message),
    broadcast(MutatedMessage),
    {noreply, State};
handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.
