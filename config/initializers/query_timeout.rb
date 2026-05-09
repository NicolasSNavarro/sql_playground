ActiveSupport.on_load(:active_record) do
  ActiveRecord::Base.connection.execute("SET statement_timeout = '5s'")
rescue StandardError
  # silently ignore if not PostgreSQL or connection not available at boot
end
