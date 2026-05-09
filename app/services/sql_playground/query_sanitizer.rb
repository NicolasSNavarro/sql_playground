module SqlPlayground
  class QuerySanitizer
    include Dry::Monads[:result]

    ALLOWED_TABLES = %w[people customers products orders circle_stocks].freeze

    FORBIDDEN_KEYWORDS = /\b(INSERT|UPDATE|DELETE|DROP|CREATE|ALTER|TRUNCATE|EXEC|EXECUTE|GRANT|REVOKE|--)\b/i.freeze

    SELECT_ONLY = /\A\s*(SELECT|WITH)\b/i.freeze

    def call(raw_sql)
      return Failure(:blank_query) if raw_sql.blank?

      sanitized = raw_sql.strip.chomp(";")

      return Failure(:not_select)        unless sanitized.match?(SELECT_ONLY)
      return Failure(:forbidden_keyword) if sanitized.match?(FORBIDDEN_KEYWORDS)
      return Failure(:query_too_long)    if sanitized.length > 2000

      Success(sanitized)
    end
  end
end
