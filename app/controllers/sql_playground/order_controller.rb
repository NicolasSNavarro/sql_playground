module SqlPlayground
  class OrderController < BaseController
    def index
      @examples = order_examples
      @description = "ORDER BY ordena los resultados por una o más columnas (ASC por defecto, DESC invertido)."
      @default_sql = "SELECT * FROM people ORDER BY birth_date"
    end

    def run
      results = execute_query(params[:sql])
      render_results(results, params[:sql])
    end

    private

    def order_examples
      [
        { label: "Por fecha ASC",       sql: "SELECT * FROM people ORDER BY birth_date" },
        { label: "Multi-columna",       sql: "SELECT * FROM people ORDER BY number_of_children DESC, surname ASC" },
        { label: "Apellido A-Z",        sql: "SELECT * FROM people ORDER BY surname ASC" },
        { label: "Más hijos primero",   sql: "SELECT * FROM people ORDER BY number_of_children DESC" },
      ]
    end
  end
end
