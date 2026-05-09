require 'rails_helper'

RSpec.describe SqlPlayground::WindowFunctionsController, type: :controller do
  describe "GET #index" do
    it "returns http success" do
      get :index
      expect(response).to have_http_status(:success)
    end

    it "assigns examples" do
      get :index
      expect(assigns(:examples)).not_to be_empty
    end
  end

  describe "POST #run" do
    context "with valid SQL" do
      it "responds with turbo stream" do
        post :run, params: { sql: "SELECT * FROM circle_stocks" }, format: :turbo_stream
        expect(response.media_type).to eq(Mime[:turbo_stream])
      end

      it "assigns window function results" do
        post :run, params: { sql: "SELECT model, SUM(stock_value) OVER () AS total FROM circle_stocks" }, format: :turbo_stream
        expect(assigns(:results)).to be_present
      end
    end

    context "with invalid SQL" do
      it "sets flash error for forbidden operation" do
        post :run, params: { sql: "DELETE FROM circle_stocks" }, format: :turbo_stream
        expect(flash[:error]).to be_present
      end
    end
  end
end
