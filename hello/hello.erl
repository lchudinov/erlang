-module(hello).
-export([start/0, greet/1, startHttp/0, request/0, init/0]).

init() ->
  inets:start(),
  ssl:start().

start() ->
  io:format("Hello, Erlang!~n").
  
greet(Name) ->
  io:format("Hello, ~s!~n", [Name]),
  io:format("Hello, ~s! again~n", [Name]).

startHttp() ->
  inets:start(httpd, [
    {port, 8080},
    {server_name, "my_server"},
    {server_root, "."},
    {document_root, "."},
    {modules, [mod_get]}
  ]).

request() -> 
  case httpc:request(get, {"https://example.com", []}, [], []) of
    {ok, {{_, 200, _}, _Headers, Body}} -> 
      io:format("Success: ~p~n", [Body]);
    
    {ok, {{_, Status, _}, _Headers, _Body}} ->
      io:format("HTTP error: ~p~n", [Status]);
    
    {error, Reason} -> 
      io:format("Request failed: ~p~n", [Reason])
  end.