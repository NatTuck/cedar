defmodule Cedar.Logs do
  use GenServer

  def start_link(_) do
    GenServer.start_link(__MODULE__, nil, name: __MODULE__)
  end

  def create() do
    GenServer.call(__MODULE__, :create)
  end

  def get(id) do
    GenServer.call(__MODULE__, {:get, id})
  end

  def add(id, text) do
    GenServer.call(__MODULE__, {:add, id, text})
  end

  @impl true
  def init(nil) do
    state = %{
      sn: 1,
      logs: %{}
    }

    {:ok, state}
  end

  def seq_to_id(xx) do
    rem(xx * 23707, 65521)
    |> Integer.to_string(16)
  end

  @impl true
  def handle_call(:create, _from, %{sn: sn, logs: logs}) do
    id = seq_to_id(sn)
    {:reply, {:ok, id}, %{sn: sn + 1, logs: Map.put(logs, id, [])}}
  end

  def handle_call({:get, id}, _from, %{logs: logs} = state) do
    case Map.fetch(logs, id) do
      {:ok, log} ->
        {:reply, {:ok, Enum.reverse(log)}, state}

      :error ->
        {:reply, {:error, "bad id"}, state}
    end
  end

  def handle_call({:add, id, text}, _from, %{logs: logs} = state) do
    case Map.fetch(logs, id) do
      {:ok, log} ->
        {:reply, :ok, %{state | logs: Map.put(logs, id, [text | log])}}

      :error ->
        {:reply, {:error, "bad id"}, state}
    end
  end
end
