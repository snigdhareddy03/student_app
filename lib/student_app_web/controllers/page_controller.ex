defmodule StudentAppWeb.PageController do
  use StudentAppWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
