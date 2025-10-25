defmodule TeacherWeb.ArtistLive.Form do
  use TeacherWeb, :live_view
  alias Teacher.Recordings
  alias Teacher.Recordings.Artist

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        {@page_title}
        <:subtitle>Manage artist information and profile details</:subtitle>
      </.header>

      <.form for={@form} id="artist-form" phx-change="validate" phx-submit="save">
        <div class="space-y-8">
          <div>
            <h3 class="text-lg font-medium mb-4">Basic Information</h3>
            <.input field={@form[:name]} type="text" label="Artist Name" />
          </div>
        </div>

        <footer class="mt-6 flex gap-4">
          <.button phx-disable-with="Saving..." variant="primary">Save Artist</.button>
          <.button navigate={~p"/artists"}>Cancel</.button>
        </footer>
      </.form>
    </Layouts.app>
    """
  end

  @impl true
  def mount(params, _session, socket) do
    {:ok, apply_action(socket, socket.assigns.live_action, params)}
  end

  defp apply_action(socket, :edit, %{"id" => id}) do
    artist = Recordings.get_artist!(id)

    socket
    |> assign(:page_title, "Edit Artist")
    |> assign(:artist, artist)
    |> assign(:form, to_form(Recordings.change_artist(artist)))
  end

  defp apply_action(socket, :new, _params) do
    artist = %Artist{}

    socket
    |> assign(:page_title, "New Artist")
    |> assign(:artist, artist)
    |> assign(:form, to_form(Recordings.change_artist(artist)))
  end

  @impl true
  def handle_event("validate", %{"artist" => artist_params}, socket) do
    changeset = Recordings.change_artist(socket.assigns.artist, artist_params)
    {:noreply, assign(socket, form: to_form(changeset, action: :validate))}
  end

  def handle_event("save", %{"artist" => artist_params}, socket) do
    save_artist(socket, socket.assigns.live_action, artist_params)
  end

  defp save_artist(socket, :edit, artist_params) do
    case Recordings.update_artist(socket.assigns.artist, artist_params) do
      {:ok, artist} ->
        {:noreply,
         socket
         |> put_flash(:info, "Artist updated successfully")
         |> push_navigate(to: ~p"/artists/#{artist}")}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp save_artist(socket, :new, artist_params) do
    case Recordings.create_artist(artist_params) do
      {:ok, artist} ->
        {:noreply,
         socket
         |> put_flash(:info, "Artist created successfully")
         |> push_navigate(to: ~p"/artists/#{artist}")}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end
end
