-module(mindmesh_mutator).
-export([mutate/1]).

-define(EMOJIS, ["🚗", "✨", "🔥", "💡", "🚀", "👍", "🎉"]).

mutate(Message) ->
    Emojis = ?EMOJIS,
    Index = random:uniform(length(Emojis)),
    Emoji = lists:nth(Index, Emojis),
    Message ++ " " ++ Emoji.
