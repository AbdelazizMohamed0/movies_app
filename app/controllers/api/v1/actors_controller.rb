module Api
  module V1
    class ActorsController < BaseController
      def search
        query = params[:query]
        if query.present?
          actors = Actor.includes(:movies).search_by_name(query)
          render json: actors, include: ['movies']
        else
          render json: { error: 'Query parameter is required' }, status: :unprocessable_entity
        end
      end
    end
  end
end 