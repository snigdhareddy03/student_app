defmodule StudentAppWeb.StudentAPIController do
  use StudentAppWeb, :controller

  alias StudentApp.Students

  # GET /api/students
  def index(conn, _params) do
    students = Students.list_students()
    json(conn, students)
  end

  # GET /api/students/:id
  def show(conn, %{"id" => id}) do
    student = Students.get_student!(id)
    json(conn, student)
  end

  # POST /api/students
  def create(conn, params) do
    case Students.create_student(params) do
      {:ok, student} ->
        conn
        |> put_status(:created)
        |> json(student)

      {:error, changeset} ->
        conn
        |> put_status(:unprocessable_entity)
        |> json(%{errors: changeset})
    end
  end

  # PUT /api/students/:id
  def update(conn, %{"id" => id} = params) do
    student = Students.get_student!(id)

    params = Map.delete(params, "id")

    case Students.update_student(student, params) do
      {:ok, student} ->
        json(conn, student)

      {:error, changeset} ->
        conn
        |> put_status(:unprocessable_entity)
        |> json(%{errors: changeset})
    end
  end

  # DELETE /api/students/:id
  def delete(conn, %{"id" => id}) do
    student = Students.get_student!(id)

    {:ok, _student} = Students.delete_student(student)

    send_resp(conn, :no_content, "")
  end
end
