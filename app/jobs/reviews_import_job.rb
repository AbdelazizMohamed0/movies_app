class ReviewsImportJob < ApplicationJob
  queue_as :default

  def perform(file_path, email = nil)
    file_name = File.basename(file_path)
    begin
      ReviewsImportService.call(file_path)
      ImportMailer.import_completed(email, file_name).deliver_now if email.present?
    rescue => e
      ImportMailer.import_failed(email, file_name, e.message).deliver_now if email.present?
      raise e
    end
  end
end
