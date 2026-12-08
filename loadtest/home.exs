defmodule Demo.Load.Home do
  use Stampede.Scenario

  # Ramps up to 50 VUs over 30 seconds, holds them for a minute and ramps
  # down. Run it with:
  #
  #     $ mix stampede.run loadtest/home.exs
  #
  @impl true
  def options do
    [
      stages: [{[second: 30], 50}, {[minute: 1], 50}, {[second: 10], 0}],
      thresholds: [{"http.request", p95: 500}, {"iteration.errors", count: 0}]
    ]
  end

  @impl true
  def run(_vu) do
    {:ok, response} = Stampede.HTTP.get("http://localhost:4000/")
    Stampede.check("status is 200", response.status == 200)

    # Waits a second before the next page, as a person would.
    Process.sleep(1_000)
  end
end
