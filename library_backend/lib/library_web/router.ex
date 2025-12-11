defmodule LibraryWeb.Router do
  use LibraryWeb, :router

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/api", LibraryWeb do
    pipe_through :api

    resources "/shelves", ShelfController, except: [:new, :edit]
    resources "/books", BookController, except: [:new, :edit]
  end
end
