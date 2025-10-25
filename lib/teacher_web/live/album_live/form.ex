defmodule TeacherWeb.AlbumLive.Form do
  use TeacherWeb, :live_view

  alias Teacher.Recordings
  alias Teacher.Recordings.Album

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        {@page_title}
        <:subtitle>Use this form to manage album records in your database.</:subtitle>
      </.header>

      <.form for={@form} id="album-form" phx-change="validate" phx-submit="save">
        <.input
          field={@form[:artist_id]}
          type="select"
          label="Artist"
          options={artist_options(@artists)}
          prompt="Select an artist"
        />
        <.input field={@form[:title]} type="text" label="Title" />
        <.input field={@form[:year]} type="text" label="Year" />
        <.input field={@form[:summary]} rows="7" type="textarea" label="Summary" />
        <footer>
          <.button phx-disable-with="Saving..." variant="primary">Save Album</.button>
          <.button navigate={return_path(@return_to, @album)}>Cancel</.button>
        </footer>
      </.form>
    </Layouts.app>
    """
  end

  @impl true
  def mount(params, _session, socket) do
    {:ok,
     socket
     |> assign(:return_to, return_to(params["return_to"]))
     |> assign(:artists, Recordings.list_artists())
     |> apply_action(socket.assigns.live_action, params)}
  end

  defp artist_options(artists) do
    Enum.map(artists, &{&1.name, &1.id})
  end

  defp return_to("show"), do: "show"
  defp return_to(_), do: "index"

  defp apply_action(socket, :edit, %{"id" => id}) do
    album = Recordings.get_album!(id)

    socket
    |> assign(:page_title, "Edit Album")
    |> assign(:album, album)
    |> assign(:form, to_form(Recordings.change_album(album)))
  end

  defp apply_action(socket, :new, _params) do
    album = %Album{}

    socket
    |> assign(:page_title, "New Album")
    |> assign(:album, album)
    |> assign(:form, to_form(Recordings.change_album(album)))
  end

  @impl true
  def handle_event("validate", %{"album" => album_params}, socket) do
    changeset = Recordings.change_album(socket.assigns.album, album_params)
    {:noreply, assign(socket, form: to_form(changeset, action: :validate))}
  end

  def handle_event("save", %{"album" => album_params}, socket) do
    save_album(socket, socket.assigns.live_action, album_params)
  end

  defp save_album(socket, :edit, album_params) do
    case Recordings.update_album(socket.assigns.album, album_params) do
      {:ok, album} ->
        {:noreply,
         socket
         |> put_flash(:info, "Album updated successfully")
         |> push_navigate(to: return_path(socket.assigns.return_to, album))}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp save_album(socket, :new, album_params) do
    case Recordings.create_album(album_params) do
      {:ok, album} ->
        {:noreply,
         socket
         |> put_flash(:info, "Album created successfully")
         |> push_navigate(to: return_path(socket.assigns.return_to, album))}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp return_path("index", _album), do: ~p"/"
  defp return_path("show", album), do: ~p"/albums/#{album}"
end
