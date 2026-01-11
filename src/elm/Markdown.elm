module Markdown exposing (renderMarkdownContent)

import Markdown.Parser as MarkdownParser
import Markdown.Renderer exposing (render,defaultHtmlRenderer)
import Html exposing (Html, div, text)
import Msg exposing (Msg)


renderMarkdownContent : String -> List (Html Msg)
renderMarkdownContent markdownText = 
    case markdownText
            |> MarkdownParser.parse
            |> Result.mapError deadEndsToString
            |> Result.andThen (\ast -> render defaultHtmlRenderer ast)
    of
        Ok rendered -> rendered
        Err errors ->
            [text errors]

deadEndsToString deadEnds =
    deadEnds
        |> List.map MarkdownParser.deadEndToString
        |> String.join "\n"
