require 'rails_helper'

RSpec.describe SqlPlayground::QueryExecutor do
  subject(:executor) { described_class.new }

  describe "#call" do
    context "with valid queries" do
      before do
        Person.create!(name: "Clara", surname: "Milaux")
        Person.create!(name: "Louis", surname: "Le Beau")
      end

      it "returns columns and rows for SELECT *" do
        result = executor.call("SELECT * FROM people")
        expect(result).to be_success
        data = result.value!
        expect(data[:columns]).to include("name", "surname")
        expect(data[:rows]).not_to be_empty
      end

      it "returns count of rows" do
        result = executor.call("SELECT COUNT(*) FROM people")
        expect(result).to be_success
        expect(result.value![:columns]).to include("count")
      end

      it "includes row count metadata" do
        result = executor.call("SELECT * FROM people")
        expect(result.value![:count]).to be > 0
      end
    end

    context "with invalid SQL" do
      it "returns failure for nonexistent table" do
        result = executor.call("SELECT BANANA FROM nonexistent_table_xyz")
        expect(result).to be_failure
        expect(result.failure.first).to eq(:sql_error)
      end
    end

    context "with forbidden operations caught by sanitizer" do
      it "returns failure for DROP" do
        result = executor.call("DROP TABLE people")
        expect(result).to be_failure
      end

      it "returns failure for INSERT" do
        result = executor.call("INSERT INTO people VALUES (1)")
        expect(result).to be_failure
      end
    end
  end
end
