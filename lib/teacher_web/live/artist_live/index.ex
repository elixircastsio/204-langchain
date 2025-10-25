defmodule TeacherWeb.ArtistLive.Index do
  use TeacherWeb, :live_view
  alias Teacher.Recordings

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Artists
        <:actions>
          <.button navigate={~p"/"}>
            <.icon name="hero-musical-note" /> Albums
          </.button>
          <.button navigate={~p"/artists/new"} variant="primary">
            <.icon name="hero-plus" /> New Artist
          </.button>
        </:actions>
      </.header>

      <.table id="artists" rows={@artists}>
        <:col :let={artist} label="Name">{artist.name}</:col>
        <:action :let={artist}>
          <.link navigate={~p"/artists/#{artist}"}>Show</.link>
        </:action>
        <:action :let={artist}>
          <.link navigate={~p"/artists/#{artist}/edit"}>Edit</.link>
        </:action>
      </.table>
    </Layouts.app>
    """
  end

  @impl true
  def mount(_params, _session, socket) do
    {:ok, assign(socket, :artists, Recordings.list_artists())}
  end
end
