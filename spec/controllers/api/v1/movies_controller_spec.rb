require 'rails_helper'

describe Api::V1::MoviesController, type: :controller do
  describe 'GET #index' do
    it 'returns a successful response' do
      get :index
      expect(response).to have_http_status(:ok)
    end
  end

  describe 'POST #import' do
    it 'returns error if no file is provided' do
      post :import
      expect(response).to have_http_status(:unprocessable_entity)
    end
  end
end 