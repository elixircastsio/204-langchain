defmodule TeacherWeb.PageController do
  use TeacherWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
