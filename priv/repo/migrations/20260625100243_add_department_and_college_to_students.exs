defmodule StudentApp.Repo.Migrations.AddDepartmentAndCollegeToStudents do
  use Ecto.Migration

  def change do
    alter table(:students) do
      add :department, :string
      add :college, :string
    end
  end
end
