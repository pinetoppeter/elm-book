module Msg exposing (..)

type Direction =
    Forwards
    | Backwards

type Msg = 
    Noop
    | RequestPages
    | GotPages String
    | TurnPage Direction
    | BookPageTurned
