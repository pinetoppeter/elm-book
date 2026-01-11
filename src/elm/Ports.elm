port module Ports exposing (..)


-- Outgoing

port requestPages: Int -> Cmd msg


-- Incoming

port gotPages : (String -> msg) -> Sub msg