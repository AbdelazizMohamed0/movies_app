require 'rails_helper'

describe Api::V1::ReviewsController, type: :controller do
  describe 'POST #import' do
    it 'returns error if no file is provided' do
      post :import
      expect(response).to have_http_status(:unprocessable_entity)
    end
  end
end 