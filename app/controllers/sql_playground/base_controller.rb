module SqlPlayground
  class BaseController < ApplicationController
    include Dry::Monads[:result]

    before_action :set_executor

    private

    def set_executor
      @executor = SqlPlayground::QueryExecutor.new
    end

    def execute_query(sql)
      case @executor.call(sql)
      in Success(data)
        data
      in Failure(:blank_query)
        flash.now[:error] = "La query no puede estar vacía"
        nil
      in Failure(:not_select)
        flash.now[:error] = "Solo se permiten consultas SELECT"
        nil
      in Failure(:forbidden_keyword)
        flash.now[:error] = "Query contiene operaciones no permitidas"
        nil
      in Failure([:sql_error, message])
        flash.now[:error] = "Error SQL: #{message}"
        nil
      in Failure(:timeout)
        flash.now[:error] = "La query tardó demasiado. Simplifícala."
        nil
      end
    end

    def render_results(results, sql)
      @results = results
      @executed_sql = sql
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_back_or_to root_path }
      end
    end
  end
end
