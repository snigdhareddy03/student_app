defmodule StudentApp.Students do
  @moduledoc """
  The Students context.
  """

  import Ecto.Query, warn: false
  alias StudentApp.Repo

  alias StudentApp.Students.Student

  @doc """
  Returns the list of students.

  ## Examples

      iex> list_students()
      [%Student{}, ...]

  """
  def list_students do
    Repo.all(Student)
  end

  def filter_students(age_operator, age, department, college) do
    import Ecto.Query

    query = from s in Student
    query =
      case {age_operator, age} do
        {"gt", value} when value not in [nil, ""] ->
          from s in query,
          where: s.age > ^String.to_integer(value)
        {"lt", value} when value not in [nil, ""] ->
          from s in query,
          where: s.age < ^String.to_integer(value)

        {"eq", value} when value not in [nil, ""] ->
          from s in query,
          where: s.age == ^String.to_integer(value)
        _ ->
          query
      end

    query =
      if department not in [nil, ""] do
        from s in query,
        where: s.department == ^department
      else
        query
      end

    query =
      if college not in [nil, ""] do
        from s in query,
        where: s.college == ^college
      else
        query
      end
    Repo.all(query)
  end

  def list_departments do
    import Ecto.Query

    Student
    |> where([s], not is_nil(s.department))
    |> where([s], s.department != " ")
    |> distinct([s], s.department)
    |> order_by([s], asc: s.department)
    |> select([s], s.department)
    |> Repo.all()
  end

  def list_colleges do
    import Ecto.Query
    Student
    |> where([s], not is_nil(s.college))
    |> where([s], s.college != "")
    |> distinct([s], s.college)
    |> order_by([s], asc: s.college)
    |> select([s], s.college)
    |> Repo.all()
  end

  @doc """
  Gets a single student.

  Raises `Ecto.NoResultsError` if the Student does not exist.

  ## Examples

      iex> get_student!(123)
      %Student{}

      iex> get_student!(456)
      ** (Ecto.NoResultsError)

  """
  def get_student!(id), do: Repo.get!(Student, id)

  @doc """
  Creates a student.

  ## Examples

      iex> create_student(%{field: value})
      {:ok, %Student{}}

      iex> create_student(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_student(attrs) do
    %Student{}
    |> Student.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a student.

  ## Examples

      iex> update_student(student, %{field: new_value})
      {:ok, %Student{}}

      iex> update_student(student, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_student(%Student{} = student, attrs) do
    student
    |> Student.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a student.

  ## Examples

      iex> delete_student(student)
      {:ok, %Student{}}

      iex> delete_student(student)
      {:error, %Ecto.Changeset{}}

  """
  def delete_student(%Student{} = student) do
    Repo.delete(student)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking student changes.

  ## Examples

      iex> change_student(student)
      %Ecto.Changeset{data: %Student{}}

  """
  def change_student(%Student{} = student, attrs \\ %{}) do
    Student.changeset(student, attrs)
  end
end
