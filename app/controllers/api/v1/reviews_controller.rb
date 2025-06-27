module Api
  module V1
    class ReviewsController < BaseController
      def import
        file = params[:file]
        email = params[:email]
        if file.present?
          file_path = Rails.root.join('tmp', file.original_filename)
          File.open(file_path, 'wb') { |f| f.write(file.read) }
          begin
            ReviewsImportService.validate!(file_path)
            ReviewsImportJob.perform_later(file_path.to_s, email)
            render json: { message: 'Reviews import started' }, status: :accepted
          rescue => e
            render json: { error: e.message }, status: :unprocessable_entity
          end
        else
          render json: { error: 'No file provided' }, status: :unprocessable_entity
        end
      end
    end
  end
end 