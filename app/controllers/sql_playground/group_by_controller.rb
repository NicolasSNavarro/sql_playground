module SqlPlayground
  class GroupByController < BaseController
    def index
      @examples = group_by_examples
      @description = "GROUP BY agrupa filas que tienen el mismo valor en una columna, permitiendo aplicar agregaciones por grupo."
      @default_sql = "SELECT buyer, SUM(spend) FROM orders GROUP BY buyer"
    end

    def run
      results = execute_query(params[:sql])
      render_results(results, params[:sql])
    end

    private

    def group_by_examples
      [
        { label: "SUM por comprador",   sql: "SELECT buyer, SUM(spend) FROM orders GROUP BY buyer" },
        { label: "COUNT por comprador", sql: "SELECT buyer, COUNT(*) FROM orders GROUP BY buyer" },
        { label: "AVG por comprador",   sql: "SELECT buyer, AVG(spend) FROM orders GROUP BY buyer" },
        { label: "Múltiples columnas",  sql: "SELECT buyer, order_date, COUNT(*) FROM orders GROUP BY buyer, order_date" },
      ]
    end
  end
end
