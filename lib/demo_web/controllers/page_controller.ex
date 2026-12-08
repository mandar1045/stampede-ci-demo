defmodule DemoWeb.PageController do
  use DemoWeb, :controller

  def home(conn, _params) do
    # A slow call, as a missing index or an extra API call would be.
    Process.sleep(20)
    render(conn, :home)
  end
end
