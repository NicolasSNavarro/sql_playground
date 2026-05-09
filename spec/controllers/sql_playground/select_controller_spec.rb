require 'rails_helper'

RSpec.describe SqlPlayground::SelectController, type: :controller do
  describe "GET #index" do
    it "returns http success" do
      get :index
      expect(response).to have_http_status(:success)
    end

    it "assigns examples" do
      get :index
      expect(assigns(:examples)).not_to be_empty
    end

    it "assigns a description" do
      get :index
      expect(assigns(:description)).to be_present
    end
  end

  describe "POST #run" do
    context "with valid SQL" do
      it "responds with turbo stream" do
        post :run, params: { sql: "SELECT * FROM people" }, format: :turbo_stream
        expect(response.media_type).to eq(Mime[:turbo_stream])
      end

      it "assigns results with columns" do
        post :run, params: { sql: "SELECT name FROM people" }, format: :turbo_stream
        expect(assigns(:results)).to be_present
        expect(assigns(:results)[:columns]).to include("name")
      end
    end

    context "with invalid SQL" do
      it "sets flash error for DROP" do
        post :run, params: { sql: "DROP TABLE people" }, format: :turbo_stream
        expect(flash[:error]).to be_present
      end

      it "sets flash error for empty query" do
        post :run, params: { sql: "" }, format: :turbo_stream
        expect(flash[:error]).to be_present
      end

      it "sets flash error for INSERT" do
        post :run, params: { sql: "INSERT INTO people VALUES (1, 'x', 'y')" }, format: :turbo_stream
        expect(flash[:error]).to be_present
      end
    end
  end
end
