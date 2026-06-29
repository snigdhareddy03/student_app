defmodule StudentAppWeb.Router do
  use StudentAppWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {StudentAppWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  # -------------------------
  # Browser Routes
  # -------------------------

  scope "/", StudentAppWeb do
    pipe_through :browser

    resources "/students", StudentController
  end

  # -------------------------
  # API Routes
  # -------------------------

  scope "/api", StudentAppWeb do
    pipe_through :api

    get "/students", StudentAPIController, :index
    get "/students/:id", StudentAPIController, :show
    post "/students", StudentAPIController, :create
    put "/students/:id", StudentAPIController, :update
    delete "/students/:id", StudentAPIController, :delete
  end

  if Application.compile_env(:student_app, :dev_routes) do
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      live_dashboard "/dashboard", metrics: StudentAppWeb.Telemetry
      forward "/mailbox", Plug.Swoosh.MailboxPreview
    end
  end
end
