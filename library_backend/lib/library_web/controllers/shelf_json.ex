defmodule LibraryWeb.ShelfJSON do
  alias Library.Catalog.Shelf

  @doc """
  Renders a list of shelves.
  """
  def index(%{shelves: shelves}) do
    %{data: for(shelf <- shelves, do: data(shelf))}
  end

  @doc """
  Renders a single shelf.
  """
  def show(%{shelf: shelf}) do
    %{data: data(shelf)}
  end

  defp data(%Shelf{} = shelf) do
    %{
      id: shelf.id,
      number: shelf.number,
      address: shelf.address
    }
  end
end
