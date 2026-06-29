defmodule StudentApp.Repo.Migrations.CreateStudents do
  use Ecto.Migration

  def change do
    create table(:students) do
      add :name, :string
      add :email, :string
      add :age, :integer

      timestamps(type: :utc_datetime)
    end
  end
end
