defmodule StripeClient do
  @behaviour StripeClient.Adapter

  @impl StripeClient.Adapter
  def create_customer(params) do
    adapter().create_customer(params)
  end

  @impl StripeClient.Adapter
  def delete_customer(id) do
    adapter().delete_customer(id)
  end

  defp adapter() do
    :stripe_client
    |> Application.fetch_env!(__MODULE__)
    |> Keyword.get(:adapter)
  end
end
