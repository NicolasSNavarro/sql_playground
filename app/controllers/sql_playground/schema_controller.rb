module SqlPlayground
  class SchemaController < BaseController
    TABLES = %w[people customers products orders circle_stocks].freeze

    def index
      conn = ActiveRecord::Base.connection
      @tables = TABLES.map do |table|
        {
          name:    table,
          columns: conn.columns(table).map do |col|
            {
              name:     col.name,
              type:     col.sql_type.split("(").first,
              nullable: col.null,
              default:  col.default
            }
          end
        }
      end
    end
  end
end
