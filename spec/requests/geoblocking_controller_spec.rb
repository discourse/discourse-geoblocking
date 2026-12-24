# frozen_string_literal: true

describe GeoblockingController do
  before { SiteSetting.geoblocking_enabled = true }

  describe "#blocked" do
    it "does not redirect users in a loop if login_required" do
      SiteSetting.login_required = true
      SiteSetting.geoblocking_allowed_countries = "EU"

      get Discourse.base_url
      expect(response.status).to eq(403)
      expect(response.body).to include("Access forbidden based on location.")
    end
  end
end
