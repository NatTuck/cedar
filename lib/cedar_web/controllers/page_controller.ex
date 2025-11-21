defmodule CedarWeb.PageController do
  use CedarWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
