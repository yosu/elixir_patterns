defmodule InitTelemetryTask do
  use Task

  def start_link(metadata) do
    Task.start_link(__MODULE__, :run, [metadata])
  end

  def run(metadata) do
    IO.puts("Running Telemetry Task")

    metrics = %{system_tyme: System.system_time()}
    :telemetry.execute(init_event(), metrics, metadata)
  end

  def init_event do
    [:simple, :supervisor, :init]
  end

  def simple_handler(_event, mesurements, metadata, _config) do
    IO.puts("Measurements: #{inspect(mesurements)}")
    IO.puts("Metadata: #{inspect(metadata)}")
  end
end
