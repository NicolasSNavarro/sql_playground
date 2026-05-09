require 'rails_helper'

RSpec.describe SqlPlayground::QuerySanitizer do
  subject(:sanitizer) { described_class.new }

  describe "#call" do
    context "with valid SELECT/WITH queries" do
      it "succeeds with CTE (WITH ... AS)" do
        cte = "WITH totals AS (SELECT buyer, SUM(spend) AS total FROM orders GROUP BY buyer) SELECT * FROM totals"
        expect(sanitizer.call(cte)).to be_success
      end

      it "succeeds with multiline CTE" do
        cte = "WITH t AS (\n  SELECT buyer FROM orders\n)\nSELECT * FROM t"
        expect(sanitizer.call(cte)).to be_success
      end

    end

    context "with valid SELECT queries" do
      it "succeeds with basic SELECT" do
        result = sanitizer.call("SELECT * FROM people")
        expect(result).to be_success
        expect(result.value!).to eq("SELECT * FROM people")
      end

      it "succeeds with WHERE clause" do
        expect(sanitizer.call("SELECT name FROM people WHERE name = 'Clara'")).to be_success
      end

      it "strips trailing semicolon" do
        result = sanitizer.call("SELECT * FROM people;")
        expect(result.value!).not_to end_with(";")
      end

      it "handles leading whitespace" do
        expect(sanitizer.call("  SELECT * FROM people")).to be_success
      end
    end

    context "with forbidden operations" do
      it "rejects SELECT with embedded DROP" do
        result = sanitizer.call("SELECT * FROM people; DROP TABLE people")
        expect(result).to be_failure
        expect(result.failure).to eq(:forbidden_keyword)
      end

      it "rejects SELECT with embedded DELETE" do
        result = sanitizer.call("SELECT * FROM people WHERE 1=1; DELETE FROM people")
        expect(result).to be_failure
        expect(result.failure).to eq(:forbidden_keyword)
      end

      it "rejects SELECT with SQL comment injection" do
        result = sanitizer.call("SELECT * FROM people -- DROP TABLE people")
        expect(result).to be_failure
        expect(result.failure).to eq(:forbidden_keyword)
      end

      %w[INSERT UPDATE DELETE DROP CREATE ALTER TRUNCATE].each do |keyword|
        it "rejects #{keyword} (returns any failure)" do
          result = sanitizer.call("#{keyword} INTO people VALUES (1)")
          expect(result).to be_failure
        end
      end
    end

    context "with non-SELECT queries" do
      it "rejects EXPLAIN" do
        result = sanitizer.call("EXPLAIN SELECT * FROM people")
        expect(result).to be_failure
        expect(result.failure).to eq(:not_select)
      end
    end

    context "with blank input" do
      it "rejects empty string" do
        expect(sanitizer.call("").failure).to eq(:blank_query)
      end

      it "rejects nil" do
        expect(sanitizer.call(nil).failure).to eq(:blank_query)
      end
    end

    context "with excessively long queries" do
      it "rejects queries over 2000 chars" do
        long_sql = "SELECT " + ("name, " * 400) + " FROM people"
        result = sanitizer.call(long_sql)
        expect(result).to be_failure
        expect(result.failure).to eq(:query_too_long)
      end
    end
  end
end
