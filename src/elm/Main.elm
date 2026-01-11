module Main exposing (..)

import Browser

import Platform.Cmd as Cmd
import Model exposing (Model, PageClass(..), Page)
import View exposing (view)
import Msg exposing (..)
import Json.Decode as Decode
import Ports exposing (gotPages, requestPages)
import Decode exposing (pagesDecoder)


-- Model

initialModel : Model
initialModel =
    { direction = Forwards
    , pageClass = None
    , pageIndex = 0
    , pages = []
    , loading = False
    }


-- Update

update : Msg -> Model -> (Model, Cmd Msg)
update msg model =
    case msg of
        Noop -> 
            (model, Cmd.none)
        RequestPages -> 
            (model, requestPages model.pageIndex)
        GotPages jsonString ->
            (handlePagesResult jsonString model)
        TurnPage direction ->
            handlePageTurn model direction
        BookPageTurned ->
            handleBookPageTurned model

handlePageTurn: Model -> Direction -> (Model, Cmd Msg)
handlePageTurn model direction =
    if direction == Forwards && model.pageIndex + 2 >= List.length model.pages then
        -- call api for more pages
        ({ model | direction = direction, loading = True }, requestPages model.pageIndex)
    else
        -- just turn the page by setting the pageClass
        ({ model | pageClass = Turned, direction = direction }, Cmd.none)

handleBookPageTurned: Model -> (Model, Cmd Msg)
handleBookPageTurned model =
    let 
        newPageIndex = getNewPageIndex model
    in ({ model | pageClass = None, pageIndex = newPageIndex, loading = False }, Cmd.none)

getNewPageIndex: Model -> Int
getNewPageIndex model =
    if model.direction == Forwards then model.pageIndex + 2 
    else if model.pageIndex - 2 > -1 
        then model.pageIndex - 2
    else 0

handlePagesResult : String -> Model -> ( Model, Cmd Msg )
handlePagesResult jsonString model =
    case (Decode.decodeString pagesDecoder jsonString) of
        Ok newPages ->
            ( { model | loading = False
                , pages = List.concat [model.pages, newPages.pages]
                , pageClass = Turned
            }, Cmd.none)
        Err _ ->
            ( model, Cmd.none )


-- Subscriptions

gotPagesResult : Model -> Sub Msg
gotPagesResult _ =
    gotPages GotPages

subscriptions : Model ->  Sub Msg
subscriptions model =
    Sub.batch 
    [ gotPagesResult model  ]


-- Program

type alias Flags = { pages: Maybe (List Page) }

main : Program Flags Model Msg
main =
    Browser.element
        { init = \flags -> ({initialModel | pages = Maybe.withDefault [] flags.pages}, Cmd.none)
        , subscriptions = subscriptions
        , update = update
        , view = view
        }
