module SqlPlayground
  class JoinsController < BaseController
    def index
      @examples = joins_examples
      @description = "JOIN combina filas de dos o más tablas usando una columna relacionada. INNER solo coincidencias, LEFT incluye todos los del lado izquierdo."
      @default_sql = "SELECT orders.id, products.name, orders.quantity FROM orders INNER JOIN products ON orders.product_id = products.id"
    end

    def run
      results = execute_query(params[:sql])
      render_results(results, params[:sql])
    end

    private

    def joins_examples
      [
        { label: "INNER JOIN",
          sql: "SELECT orders.id, products.name, orders.quantity FROM orders INNER JOIN products ON orders.product_id = products.id" },
        { label: "LEFT JOIN",
          sql: "SELECT orders.id, products.name, orders.quantity FROM orders LEFT JOIN products ON orders.product_id = products.id" },
        { label: "LEFT JOIN (NULL visible)",
          sql: "SELECT orders.id, products.name FROM orders LEFT JOIN products ON orders.product_id = products.id WHERE products.id IS NULL" },
        { label: "Triple JOIN",
          sql: "SELECT orders.id, customers.name AS customer, products.name AS product, orders.spend FROM orders LEFT JOIN customers ON orders.customer_id = customers.customer_id LEFT JOIN products ON orders.product_id = products.id" },
        { label: "JOIN + filtro",
          sql: "SELECT customers.name, products.name AS product, orders.spend FROM orders INNER JOIN customers ON orders.customer_id = customers.customer_id INNER JOIN products ON orders.product_id = products.id WHERE customers.country = 'France'" },
      ]
    end
  end
end
