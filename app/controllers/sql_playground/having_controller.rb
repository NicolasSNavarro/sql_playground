module SqlPlayground
  class HavingController < BaseController
    def index
      @examples = having_examples
      @description = "HAVING filtra grupos creados por GROUP BY. Diferencia con WHERE: WHERE filtra filas, HAVING filtra grupos."
      @default_sql = "SELECT buyer, SUM(spend) AS total_spend FROM orders GROUP BY buyer HAVING SUM(spend) > 5"
    end

    def run
      results = execute_query(params[:sql])
      render_results(results, params[:sql])
    end

    private

    def having_examples
      [
        { label: "HAVING SUM > 5",      sql: "SELECT buyer, SUM(spend) AS total_spend FROM orders GROUP BY buyer HAVING SUM(spend) > 5" },
        { label: "HAVING COUNT > 2",    sql: "SELECT buyer, COUNT(*) AS num_orders FROM orders GROUP BY buyer HAVING COUNT(*) > 2" },
        { label: "WHERE (pre-group)",   sql: "SELECT buyer, SUM(spend) FROM orders WHERE spend > 1 GROUP BY buyer" },
        { label: "WHERE + HAVING",      sql: "SELECT buyer, SUM(spend) AS total FROM orders WHERE spend > 0.5 GROUP BY buyer HAVING SUM(spend) > 3" },
      ]
    end
  end
end
