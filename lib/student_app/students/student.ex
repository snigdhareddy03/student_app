defmodule StudentApp.Students.Student do
  use Ecto.Schema
  import Ecto.Changeset

  @derive {Jason.Encoder, only: [
    :id,
    :name,
    :email,
    :age,
    :department,
    :college,
    :inserted_at,
    :updated_at
  ]}

  schema "students" do
    field :name, :string
    field :email, :string
    field :age, :integer
    field :department, :string
    field :college, :string

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(student, attrs) do
    student
    |> cast(attrs, [:name, :email, :age, :department, :college])
    |> validate_required([:name, :email, :age, :department, :college])
  end
end
