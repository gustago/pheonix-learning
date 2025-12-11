defmodule Library.CatalogFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Library.Catalog` context.
  """

  @doc """
  Generate a shelf.
  """
  def shelf_fixture(attrs \\ %{}) do
    {:ok, shelf} =
      attrs
      |> Enum.into(%{
        address: "some address",
        number: "some number"
      })
      |> Library.Catalog.create_shelf()

    shelf
  end

  @doc """
  Generate a book.
  """
  def book_fixture(attrs \\ %{}) do
    shelf = if attrs[:shelf_id], do: %{id: attrs[:shelf_id]}, else: shelf_fixture()

    {:ok, book} =
      attrs
      |> Enum.into(%{
        author: "some author",
        title: "some title",
        shelf_id: shelf.id
      })
      |> Library.Catalog.create_book()

    book
  end
end
