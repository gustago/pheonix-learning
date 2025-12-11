defmodule LibraryWeb.ShelfControllerTest do
  use LibraryWeb.ConnCase

  import Library.CatalogFixtures

  alias Library.Catalog.Shelf

  @create_attrs %{
    address: "some address",
    number: "some number"
  }
  @update_attrs %{
    address: "some updated address",
    number: "some updated number"
  }
  @invalid_attrs %{address: nil, number: nil}

  setup %{conn: conn} do
    {:ok, conn: put_req_header(conn, "accept", "application/json")}
  end

  describe "index" do
    test "lists all shelves", %{conn: conn} do
      conn = get(conn, ~p"/api/shelves")
      assert json_response(conn, 200)["data"] == []
    end
  end

  describe "create shelf" do
    test "renders shelf when data is valid", %{conn: conn} do
      conn = post(conn, ~p"/api/shelves", shelf: @create_attrs)
      assert %{"id" => id} = json_response(conn, 201)["data"]

      conn = get(conn, ~p"/api/shelves/#{id}")

      assert %{
               "id" => ^id,
               "address" => "some address",
               "number" => "some number"
             } = json_response(conn, 200)["data"]
    end

    test "renders errors when data is invalid", %{conn: conn} do
      conn = post(conn, ~p"/api/shelves", shelf: @invalid_attrs)
      assert json_response(conn, 422)["errors"] != %{}
    end
  end

  describe "update shelf" do
    setup [:create_shelf]

    test "renders shelf when data is valid", %{conn: conn, shelf: %Shelf{id: id} = shelf} do
      conn = put(conn, ~p"/api/shelves/#{shelf}", shelf: @update_attrs)
      assert %{"id" => ^id} = json_response(conn, 200)["data"]

      conn = get(conn, ~p"/api/shelves/#{id}")

      assert %{
               "id" => ^id,
               "address" => "some updated address",
               "number" => "some updated number"
             } = json_response(conn, 200)["data"]
    end

    test "renders errors when data is invalid", %{conn: conn, shelf: shelf} do
      conn = put(conn, ~p"/api/shelves/#{shelf}", shelf: @invalid_attrs)
      assert json_response(conn, 422)["errors"] != %{}
    end
  end

  describe "delete shelf" do
    setup [:create_shelf]

    test "deletes chosen shelf", %{conn: conn, shelf: shelf} do
      conn = delete(conn, ~p"/api/shelves/#{shelf}")
      assert response(conn, 204)

      assert_error_sent 404, fn ->
        get(conn, ~p"/api/shelves/#{shelf}")
      end
    end
  end

  defp create_shelf(_) do
    shelf = shelf_fixture()
    %{shelf: shelf}
  end
end
