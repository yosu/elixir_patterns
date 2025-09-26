defmodule Webhooks.Supervisor do
  use Supervisor

  def start_link(opts) do
    Supervisor.start_link(__MODULE__, opts, name: __MODULE__)
  end

  @impl true
  def init(opts) do
    partitions = Keyword.get(opts, :partition, System.schedulers_online())

    children = [
      {PartitionSupervisor,
      child_spec: Task.Supervisor, name: Webhooks.TaskSupervisors, partition: partitions},
      Webhooks.Manager
    ]
    Supervisor.init(children, strategy: :one_for_one)
  end
end
