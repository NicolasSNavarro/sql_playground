module SqlPlayground
  class AggregationsController < BaseController
    def index
      @examples = aggregation_examples
      @description = "Las funciones de agregación calculan un valor único a partir de varias filas: COUNT, SUM, AVG, MIN, MAX."
      @default_sql = "SELECT COUNT(*) FROM orders"
    end

    def run
      results = execute_query(params[:sql])
      render_results(results, params[:sql])
    end

    private

    def aggregation_examples
      [
        { label: "COUNT(buyer)",        sql: "SELECT COUNT(buyer) FROM orders" },
        { label: "COUNT(*)",            sql: "SELECT COUNT(*) FROM orders" },
        { label: "SUM(spend)",          sql: "SELECT SUM(spend) FROM orders" },
        { label: "MAX(spend)",          sql: "SELECT MAX(spend) FROM orders" },
        { label: "MIN(spend)",          sql: "SELECT MIN(spend) FROM orders" },
        { label: "MAX + MIN",           sql: "SELECT MAX(spend), MIN(quantity) FROM orders" },
        { label: "AVG(spend)",          sql: "SELECT AVG(spend) FROM orders" },
      ]
    end
  end
end
