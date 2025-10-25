defmodule Teacher.Repo.Migrations.CreateAlbums do
  use Ecto.Migration

  def change do
    create table(:albums) do
      add :summary, :text
      add :title, :string
      add :year, :integer

      timestamps(type: :utc_datetime)
    end
  end
end
