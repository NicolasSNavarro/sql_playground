module SqlPlayground
  class QueryExecutor
    include Dry::Monads[:result, :do]

    QUERY_TIMEOUT_SECONDS = 5
    MAX_ROWS = 500

    def initialize(sanitizer: QuerySanitizer.new)
      @sanitizer = sanitizer
    end

    def call(raw_sql)
      sanitizer_result = @sanitizer.call(raw_sql)
      return sanitizer_result if sanitizer_result.failure?

      safe_sql = sanitizer_result.value!

      result = execute_with_timeout(safe_sql)
      Success(result)
    rescue ActiveRecord::StatementInvalid => e
      Failure([:sql_error, e.message.split("\n").first])
    rescue Timeout::Error
      Failure(:timeout)
    end

    private

    def execute_with_timeout(sql)
      rows = nil
      Timeout.timeout(QUERY_TIMEOUT_SECONDS) do
        rows = ActiveRecord::Base.connection.exec_query(sql)
      end
      {
        columns: rows.columns,
        rows:    rows.rows.first(MAX_ROWS),
        count:   rows.rows.length
      }
    end
  end
end
