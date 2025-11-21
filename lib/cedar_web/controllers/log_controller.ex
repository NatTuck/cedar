defmodule CedarWeb.LogController do
  use CedarWeb, :controller

  alias Cedar.Logs

  def create(conn, _params) do
    {:ok, id} = Logs.create()
    {:ok, log} = Logs.get(id)
    render(conn, :show, id: id, log: log)
  end

  def show(conn, %{"id" => id}) do
    {:ok, log} = Logs.get(id)
    render(conn, :show, id: id, log: log)
  end

  def get_text(conn, %{"id" => id}) do
    {:ok, lines} = Logs.get(id)

    text =
      Enum.map(lines, &"#{&1}\n")
      |> Enum.join("")

    conn
    |> put_resp_content_type("text/plain")
    |> send_resp(200, text)
  end

  def add_text(conn, %{"id" => id, "line" => line}) do
    :ok = Logs.add(id, line)

    conn
    |> put_resp_content_type("text/plain")
    |> send_resp(200, "OK")
  end
end
