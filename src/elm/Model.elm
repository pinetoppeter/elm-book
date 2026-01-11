module Model exposing (Model, PageClass(..), Page, PagesResult)
import Msg exposing (Direction)

type PageClass = 
    Turned
    | None

type alias Model = 
    { direction: Direction
    , pageClass: PageClass
    , pageIndex: Int
    , pages: List Page
    , loading: Bool
    }

type alias PagesResult = 
    { pages: List Page }

type alias Page = 
    { content: Maybe String
    }