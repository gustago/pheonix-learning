defmodule Library.Catalog.Shelf do
  use Ecto.Schema
  import Ecto.Changeset

  @primary_key {:id, :binary_id, autogenerate: true}
  @foreign_key_type :binary_id
  schema "shelves" do
    field :address, :string
    field :number, :string
    has_many :books, Library.Catalog.Book

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(shelf, attrs) do
    shelf
    |> cast(attrs, [:number, :address])
    |> validate_required([:number, :address])
  end
end
