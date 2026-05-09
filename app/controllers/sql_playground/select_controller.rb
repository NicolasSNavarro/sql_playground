module SqlPlayground
  class SelectController < BaseController
    def index
      @examples = select_examples
      @description = "La cláusula SELECT elige qué columnas mostrar de una tabla."
      @default_sql = "SELECT * FROM people"
    end

    def run
      results = execute_query(params[:sql])
      render_results(results, params[:sql])
    end

    private

    def select_examples
      [
        { label: "Todos los campos",    sql: "SELECT * FROM people" },
        { label: "Solo nombre",         sql: "SELECT name FROM people" },
        { label: "Nombre y apellido",   sql: "SELECT name, surname FROM people" },
        { label: "DISTINCT hijos",      sql: "SELECT DISTINCT number_of_children FROM people" },
        { label: "Alias con AS",        sql: "SELECT name AS first_name FROM people" },
      ]
    end
  end
end
