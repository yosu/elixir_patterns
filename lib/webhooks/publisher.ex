defmodule Webhooks.Publisher do
  require Logger

  def send(url, params) do
    Logger.info("Sending webhook to #{url} with params: #{inspect(params)}")

    Process.sleep(500)

    case Enum.random(1..10) do
      1 -> raise "An error occured while sending the webhook"
      2 -> :error
      3 -> :bad_match = Enum.random([1, 2, 3, 4, 5])
      _ -> :ok
    end
  end
end
