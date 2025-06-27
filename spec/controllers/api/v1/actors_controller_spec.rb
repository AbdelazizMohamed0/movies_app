require 'rails_helper'

describe Api::V1::ActorsController, type: :controller do
  describe 'GET #search' do
    it 'returns error if no query param is provided' do
      get :search
      expect(response).to have_http_status(:unprocessable_entity)
    end
  end
end 