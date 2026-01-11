module Decode exposing (..)
import Json.Decode exposing (string)
import Json.Decode exposing (succeed)
import Json.Decode.Pipeline exposing (required)
import Json.Decode exposing (Decoder)
import Model exposing (Page, PagesResult)
import Json.Decode exposing (list)

pagesDecoder : Decoder PagesResult
pagesDecoder =
    succeed buildPages 
        |> required "pages" (list pageDecoder)

buildPages : List Page -> PagesResult
buildPages pages =
    { pages = pages }

pageDecoder : Decoder Page
pageDecoder = 
    succeed buildPage
        |> required "content" string

buildPage : String -> Page
buildPage content = 
    { content = Just content }