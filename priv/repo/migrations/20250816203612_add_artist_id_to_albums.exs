defmodule Teacher.Repo.Migrations.AddArtistIdToAlbums do
  use Ecto.Migration

  def change do
    alter table(:albums) do
      add :artist_id, references(:artists, on_delete: :restrict)
    end

    create index(:albums, [:artist_id])
  end
end
