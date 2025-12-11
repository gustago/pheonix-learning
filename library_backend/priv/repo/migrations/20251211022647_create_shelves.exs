defmodule Library.Repo.Migrations.CreateShelves do
  use Ecto.Migration

  def change do
    create table(:shelves, primary_key: false) do
      add :id, :binary_id, primary_key: true
      add :number, :string
      add :address, :string

      timestamps(type: :utc_datetime)
    end
  end
end
