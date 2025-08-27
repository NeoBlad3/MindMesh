-module(mindmesh_tests).
-include_lib("eunit/include/eunit.hrl").

mutator_test_() ->
    {setup,
     fun() -> ok end,
     fun(_) -> ok end,
     [
      ?_test(test_mutation_changes_message()),
      ?_test(test_mutation_preserves_original_message()),
      ?_test(test_mutation_adds_emoji())
     ]
    }.

test_mutation_changes_message() ->
    Original = "Hello",
    Mutated = mindmesh_mutator:mutate(Original),
    ?assertNotEqual(Original, Mutated).

test_mutation_preserves_original_message() ->
    Original = "This is a test",
    Mutated = mindmesh_mutator:mutate(Original),
    ?assertNotEqual(nomatch, string:prefix(Mutated, Original)).

test_mutation_adds_emoji() ->
    Original = "Another test",
    Mutated = mindmesh_mutator:mutate(Original),
    Parts = string:tokens(Mutated, " "),
    LastPart = lists:last(Parts),
    Emojis = ["🚗", "✨", "🔥", "💡", "🚀", "👍", "🎉"],
    ?assert(lists:member(LastPart, Emojis)).
