module SqlPlayground
  class WhereController < BaseController
    def index
      @examples = where_examples
      @description = "WHERE filtra filas según condiciones. Combina con AND, OR, LIKE, IN, IS NULL."
      @default_sql = "SELECT * FROM people WHERE name = 'Clara'"
    end

    def run
      results = execute_query(params[:sql])
      render_results(results, params[:sql])
    end

    private

    def where_examples
      [
        { label: "Igualdad",            sql: "SELECT * FROM people WHERE name = 'Clara'" },
        { label: "Número exacto",       sql: "SELECT * FROM people WHERE number_of_children = 0" },
        { label: "OR",                  sql: "SELECT * FROM people WHERE name = 'Clara' OR number_of_children = 0" },
        { label: "AND",                 sql: "SELECT * FROM people WHERE name = 'Clara' AND number_of_children = 0" },
        { label: "LIKE",                sql: "SELECT * FROM people WHERE name LIKE 'C%'" },
        { label: "IN",                  sql: "SELECT * FROM people WHERE name IN ('Louis', 'David')" },
        { label: "NOT IN",              sql: "SELECT * FROM people WHERE name NOT IN ('Louis', 'David')" },
        { label: "IS NULL",             sql: "SELECT * FROM people WHERE time_for_each_child IS NULL" },
        { label: "IS NOT NULL",         sql: "SELECT * FROM people WHERE time_for_each_child IS NOT NULL" },
      ]
    end
  end
end
