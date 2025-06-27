class ImportMailer < ApplicationMailer
  def import_completed(email, file_name)
    @file_name = file_name
    mail(to: email, subject: "Import Completed: #{@file_name}")
  end

  def import_failed(email, file_name, error)
    @file_name = file_name
    @error = error
    mail(to: email, subject: "Import Failed: #{@file_name}")
  end
end 