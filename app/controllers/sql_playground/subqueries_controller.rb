module SqlPlayground
  class SubqueriesController < BaseController
    def index
      @examples = subquery_examples
      @description = "Las subqueries (WITH ... AS) permiten definir CTEs — tablas temporales reutilizables dentro de una query compleja."
      @default_sql = <<~SQL.strip
        WITH buyer_totals AS (
          SELECT buyer, SUM(spend) AS total_spend
          FROM orders
          GROUP BY buyer
        )
        SELECT buyer, total_spend
        FROM buyer_totals
        ORDER BY total_spend DESC
      SQL
    end

    def run
      results = execute_query(params[:sql])
      render_results(results, params[:sql])
    end

    private

    def subquery_examples
      [
        { label: "CTE: totales por comprador",
          sql: "WITH buyer_totals AS (\n  SELECT buyer, SUM(spend) AS total_spend\n  FROM orders\n  GROUP BY buyer\n)\nSELECT buyer, total_spend\nFROM buyer_totals\nORDER BY total_spend DESC" },
        { label: "CTE: margen sobre total",
          sql: "WITH totals AS (\n  SELECT buyer, SUM(spend) AS total\n  FROM orders\n  GROUP BY buyer\n),\ngrand AS (\n  SELECT SUM(total) AS grand_total FROM totals\n)\nSELECT buyer, total, ROUND(total * 100.0 / grand_total, 2) AS pct\nFROM totals, grand\nORDER BY pct DESC" },
        { label: "CTE: clientes activos",
          sql: "WITH active_buyers AS (\n  SELECT DISTINCT customer_id FROM orders WHERE customer_id IS NOT NULL\n)\nSELECT customers.name, customers.country\nFROM customers\nINNER JOIN active_buyers ON customers.customer_id = active_buyers.customer_id" },
        { label: "Subquery en WHERE",
          sql: "SELECT name, surname FROM customers WHERE customer_id IN (\n  SELECT customer_id FROM orders WHERE spend > 2\n)" },
      ]
    end
  end
end
