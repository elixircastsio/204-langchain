defmodule TeacherWeb.ArtistLive.Show do
  use TeacherWeb, :live_view
  alias Teacher.Recordings

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        {@artist.name}
        <:actions>
          <.button navigate={~p"/artists/#{@artist}/edit"}>Edit Artist</.button>
        </:actions>
      </.header>

      <div class="mt-8">
        <.header>
          Albums
          <:subtitle>{length(@artist.albums)} album(s)</:subtitle>
        </.header>
      </div>

      <.table id="albums" rows={@artist.albums}>
        <:col :let={album} label="Title">{album.title}</:col>
        <:col :let={album} label="Year">{album.year}</:col>
        <:action :let={album}>
          <.link navigate={~p"/albums/#{album}"}>View</.link>
        </:action>
      </.table>

      <div class="mt-8">
        <.button navigate={~p"/artists"}>
          <.icon name="hero-arrow-left" /> Back to artists
        </.button>
      </div>
    </Layouts.app>
    """
  end

  @impl true
  def mount(%{"id" => id}, _session, socket) do
    {:ok, assign(socket, :artist, Recordings.get_artist_with_albums!(id))}
  end
end
