module SqlPlayground
  class WindowFunctionsController < BaseController
    def index
      @examples = window_examples
      @description = "Las Window Functions calculan valores sobre un conjunto de filas relacionadas sin colapsar los resultados como GROUP BY."
      @default_sql = "SELECT model, model_type, stock_value, SUM(stock_value) OVER () AS total_stock FROM circle_stocks"
    end

    def run
      results = execute_query(params[:sql])
      render_results(results, params[:sql])
    end

    private

    def window_examples
      [
        { label: "SUM OVER ()",
          sql: "SELECT model, model_type, stock_value, SUM(stock_value) OVER () AS total_stock FROM circle_stocks" },
        { label: "SUM OVER PARTITION BY",
          sql: "SELECT model, model_type, stock_value, SUM(stock_value) OVER (PARTITION BY model_type) AS type_total FROM circle_stocks" },
        { label: "ROW_NUMBER por tipo",
          sql: "SELECT model, model_type, stock_value, ROW_NUMBER() OVER (PARTITION BY model_type ORDER BY stock_value DESC) AS rank FROM circle_stocks" },
        { label: "AVG OVER PARTITION BY",
          sql: "SELECT model, model_type, stock_value, AVG(stock_value) OVER (PARTITION BY model_type) AS avg_by_type FROM circle_stocks" },
        { label: "RANK (con empates)",
          sql: "SELECT model, model_type, stock_value, RANK() OVER (ORDER BY stock_value DESC) AS overall_rank FROM circle_stocks" },
      ]
    end
  end
end
