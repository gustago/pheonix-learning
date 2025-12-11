defmodule Library.CatalogTest do
  use Library.DataCase

  alias Library.Catalog

  describe "shelves" do
    alias Library.Catalog.Shelf

    import Library.CatalogFixtures

    @invalid_attrs %{number: nil, address: nil}

    test "list_shelves/0 returns all shelves" do
      shelf = shelf_fixture()
      assert Catalog.list_shelves() == [shelf]
    end

    test "get_shelf!/1 returns the shelf with given id" do
      shelf = shelf_fixture()
      assert Catalog.get_shelf!(shelf.id) == shelf
    end

    test "create_shelf/1 with valid data creates a shelf" do
      valid_attrs = %{number: "some number", address: "some address"}

      assert {:ok, %Shelf{} = shelf} = Catalog.create_shelf(valid_attrs)
      assert shelf.number == "some number"
      assert shelf.address == "some address"
    end

    test "create_shelf/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Catalog.create_shelf(@invalid_attrs)
    end

    test "update_shelf/2 with valid data updates the shelf" do
      shelf = shelf_fixture()
      update_attrs = %{number: "some updated number", address: "some updated address"}

      assert {:ok, %Shelf{} = shelf} = Catalog.update_shelf(shelf, update_attrs)
      assert shelf.number == "some updated number"
      assert shelf.address == "some updated address"
    end

    test "update_shelf/2 with invalid data returns error changeset" do
      shelf = shelf_fixture()
      assert {:error, %Ecto.Changeset{}} = Catalog.update_shelf(shelf, @invalid_attrs)
      assert shelf == Catalog.get_shelf!(shelf.id)
    end

    test "delete_shelf/1 deletes the shelf" do
      shelf = shelf_fixture()
      assert {:ok, %Shelf{}} = Catalog.delete_shelf(shelf)
      assert_raise Ecto.NoResultsError, fn -> Catalog.get_shelf!(shelf.id) end
    end

    test "change_shelf/1 returns a shelf changeset" do
      shelf = shelf_fixture()
      assert %Ecto.Changeset{} = Catalog.change_shelf(shelf)
    end
  end

  describe "books" do
    alias Library.Catalog.Book

    import Library.CatalogFixtures

    @invalid_attrs %{title: nil, author: nil, shelf_id: nil}

    test "list_books/0 returns all books" do
      book = book_fixture()
      assert Catalog.list_books() |> Enum.map(& &1.id) == [book.id]
    end

    test "get_book!/1 returns the book with given id" do
      book = book_fixture()
      assert Catalog.get_book!(book.id).id == book.id
    end

    test "create_book/1 with valid data creates a book" do
      shelf = shelf_fixture()
      valid_attrs = %{title: "some title", author: "some author", shelf_id: shelf.id}

      assert {:ok, %Book{} = book} = Catalog.create_book(valid_attrs)
      assert book.title == "some title"
      assert book.author == "some author"
      assert book.shelf_id == shelf.id
    end

    test "create_book/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Catalog.create_book(@invalid_attrs)
    end

    test "update_book/2 with valid data updates the book" do
      book = book_fixture()
      update_attrs = %{title: "some updated title", author: "some updated author"}

      assert {:ok, %Book{} = book} = Catalog.update_book(book, update_attrs)
      assert book.title == "some updated title"
      assert book.author == "some updated author"
    end

    test "update_book/2 with invalid data returns error changeset" do
      book = book_fixture()
      assert {:error, %Ecto.Changeset{}} = Catalog.update_book(book, @invalid_attrs)
      assert book.id == Catalog.get_book!(book.id).id
    end

    test "delete_book/1 deletes the book" do
      book = book_fixture()
      assert {:ok, %Book{}} = Catalog.delete_book(book)
      assert_raise Ecto.NoResultsError, fn -> Catalog.get_book!(book.id) end
    end

    test "change_book/1 returns a book changeset" do
      book = book_fixture()
      assert %Ecto.Changeset{} = Catalog.change_book(book)
    end
  end
end
