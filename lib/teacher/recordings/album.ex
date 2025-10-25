defmodule Teacher.Recordings.Album do
  use Ecto.Schema
  import Ecto.Changeset

  schema "albums" do
    field :summary, :string
    field :title, :string
    field :year, :integer

    belongs_to :artist, Teacher.Recordings.Artist

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(album, attrs) do
    album
    |> cast(attrs, [:summary, :title, :year, :artist_id])
    |> validate_required([:summary, :title, :year, :artist_id])
    |> foreign_key_constraint(:artist_id)
  end
end
