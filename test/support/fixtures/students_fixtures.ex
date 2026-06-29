defmodule StudentApp.StudentsFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `StudentApp.Students` context.
  """

  @doc """
  Generate a student.
  """
  def student_fixture(attrs \\ %{}) do
    {:ok, student} =
      attrs
      |> Enum.into(%{
        age: 42,
        email: "some email",
        name: "some name"
      })
      |> StudentApp.Students.create_student()

    student
  end
end
