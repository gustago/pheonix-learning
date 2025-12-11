defmodule Library.Catalog.Book do
  use Ecto.Schema
  import Ecto.Changeset

  @primary_key {:id, :binary_id, autogenerate: true}
  @foreign_key_type :binary_id
  schema "books" do
    field :author, :string
    field :title, :string
    belongs_to :shelf, Library.Catalog.Shelf

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(book, attrs) do
    book
    |> cast(attrs, [:title, :author, :shelf_id])
    |> validate_required([:title, :author, :shelf_id])
    |> foreign_key_constraint(:shelf_id)
  end
end
