module View exposing (view)

import Model exposing (Model, PageClass(..))
import Html exposing (Html, div, text)
import Html.Attributes exposing (class)
import Html.Events exposing (on, onClick)
import Json.Decode as Decode
import Msg exposing (Msg, Msg(..), Direction(..), Direction)
import Markdown exposing (renderMarkdownContent)

type PageAlignment = Left | Right

view : Model -> Html Msg
view model=
    div [ class "book-container" ] 
    [
        div [ class (bookClass model) ] [
            div [ class "book-content" ]
            (List.concat [(bookPages model), (bookActions model)])
        ]
    ]

bookClass: Model -> String
bookClass model =
    "book" ++ (if model.loading then " loading"  else "")

bookPages: Model -> List (Html Msg)
bookPages model =
    [ div [ class "book-page cover" ][
        (pageText model -2)
    ]
    , div [ class ("book-page page-left " ++ (getPageClass Left model)), on "transitionend" (Decode.succeed BookPageTurned) ][  
        (pageText model -1)
    ]
    , div [ class ("book-page page-left-back " ++ (getPageClass Left model))][     
        (pageText model 0)
    ]
    , div [ class ("book-page page-right " ++ (getPageClass Right model)), on "transitionend" (Decode.succeed BookPageTurned) ][
        (pageText model 1)
    ]
    , div [ class ("book-page page-right-back " ++ (getPageClass Right model))][   
        (pageText model 2)
    ]
    , div [ class "book-page page-last" ][ 
        (pageText model 3)
    ]]

bookActions: Model -> List (Html Msg)
bookActions model =
    [ div [ class ("book-action book-action-left" ++ (bookActionClass model Backwards)), onClick (TurnPage Backwards)][]
    , div [ class ("book-action book-action-right" ++ (bookActionClass model Forwards)), onClick (TurnPage Forwards)][]
    ]

bookActionClass: Model -> Direction -> String
bookActionClass model direction =
    case direction of
        Backwards -> if model.pageIndex - 1 < 0 then " disabled" else ""
        Forwards -> ""

pageText: Model -> Int -> Html Msg
pageText model pageNum =
    case (List.head (List.drop (model.pageIndex + pageNum) model.pages)) of 
        Just page ->
            case page.content of 
                Just content -> renderPageContent content (model.pageIndex + pageNum)
                Nothing -> div [ class "page-content" ][ text "" ]
        Nothing-> div [][ text "" ]

renderPageContent: String -> Int -> Html Msg
renderPageContent content pageNum =
    div [ class "page-content" ] [ 
        div [ class "page-text" ] (renderMarkdownContent content),
        div [ class "page-number" ] [ text (if pageNum > 0 then (String.fromInt pageNum) else "" )]
    ]

getPageClass: PageAlignment -> Model -> String
getPageClass pageAlignment model =
    case model.pageClass of
        Turned -> 
            case pageAlignment of
                Left -> if model.direction == Backwards then "turned" else ""
                Right -> if model.direction == Forwards then "turned" else ""
        None -> ""
