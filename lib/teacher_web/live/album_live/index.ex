defmodule TeacherWeb.AlbumLive.Index do
  use TeacherWeb, :live_view

  alias Teacher.Recordings

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Listing Albums
        <:actions>
          <.button navigate={~p"/artists"}>
            <.icon name="hero-user-group" /> Artists
          </.button>
          <.button variant="primary" navigate={~p"/albums/new"}>
            <.icon name="hero-plus" /> New Album
          </.button>
        </:actions>
      </.header>

      <.table
        id="albums"
        rows={@streams.albums}
        row_click={fn {_id, album} -> JS.navigate(~p"/albums/#{album}") end}
      >
        <:col :let={{_id, album}} label="Artist">
          {album.artist && album.artist.name}
        </:col>
        <:col :let={{_id, album}} label="Summary">
          <%= if String.length(album.summary || "") > 50 do %>
            {String.slice(album.summary, 0, 50) <> "..."}
          <% else %>
            {album.summary}
          <% end %>
        </:col>
        <:col :let={{_id, album}} label="Title">{album.title}</:col>
        <:col :let={{_id, album}} label="Year">{album.year}</:col>
        <:action :let={{_id, album}}>
          <div class="sr-only">
            <.link navigate={~p"/albums/#{album}"}>Show</.link>
          </div>
          <.link navigate={~p"/albums/#{album}/edit"}>Edit</.link>
        </:action>
        <:action :let={{id, album}}>
          <.link
            phx-click={JS.push("delete", value: %{id: album.id}) |> hide("##{id}")}
            data-confirm="Are you sure?"
          >
            Delete
          </.link>
        </:action>
      </.table>
    </Layouts.app>
    """
  end

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Listing Albums")
     |> stream(:albums, Recordings.list_albums())}
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    album = Recordings.get_album!(id)
    {:ok, _} = Recordings.delete_album(album)

    {:noreply, stream_delete(socket, :albums, album)}
  end
end
