require 'rails_helper'

RSpec.describe "SQL Playground", type: :system do
  before { driven_by(:rack_test) }

  it "shows SELECT page on root" do
    visit root_path
    expect(page).to have_content("SELECT")
    expect(page).to have_selector(".sql-editor")
  end

  it "navigates between sections without reload" do
    visit root_path
    click_link "WHERE"
    expect(page).to have_content("WHERE")
    expect(page).to have_selector(".sql-editor")
  end

  it "shows examples in sidebar" do
    visit root_path
    expect(page).to have_selector(".example-btn")
  end

  it "displays run button" do
    visit root_path
    expect(page).to have_selector(".run-btn")
  end

  it "shows navbar brand" do
    visit root_path
    expect(page).to have_content("SQLPlayground")
  end
end
