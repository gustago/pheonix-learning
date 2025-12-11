defmodule LibraryWeb.ShelfController do
  use LibraryWeb, :controller

  alias Library.Catalog
  alias Library.Catalog.Shelf

  action_fallback LibraryWeb.FallbackController

  def index(conn, _params) do
    shelves = Catalog.list_shelves()
    render(conn, :index, shelves: shelves)
  end

  def create(conn, %{"shelf" => shelf_params}) do
    with {:ok, %Shelf{} = shelf} <- Catalog.create_shelf(shelf_params) do
      conn
      |> put_status(:created)
      |> put_resp_header("location", ~p"/api/shelves/#{shelf}")
      |> render(:show, shelf: shelf)
    end
  end

  def show(conn, %{"id" => id}) do
    shelf = Catalog.get_shelf!(id)
    render(conn, :show, shelf: shelf)
  end

  def update(conn, %{"id" => id, "shelf" => shelf_params}) do
    shelf = Catalog.get_shelf!(id)

    with {:ok, %Shelf{} = shelf} <- Catalog.update_shelf(shelf, shelf_params) do
      render(conn, :show, shelf: shelf)
    end
  end

  def delete(conn, %{"id" => id}) do
    shelf = Catalog.get_shelf!(id)

    with {:ok, %Shelf{}} <- Catalog.delete_shelf(shelf) do
      send_resp(conn, :no_content, "")
    end
  end
end
