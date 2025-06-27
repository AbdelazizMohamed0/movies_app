require 'csv'

class ReviewsImportService
  REQUIRED_COLUMNS = %w[Movie User Stars Review].freeze

  def self.validate!(file_path)
    csv = CSV.read(file_path, headers: true)
    missing_columns = REQUIRED_COLUMNS - csv.headers
    unless missing_columns.empty?
      raise "Missing required columns: #{missing_columns.join(', ')}"
    end
  end

  def self.call(file_path)
    csv = CSV.read(file_path, headers: true)
    csv.each do |row|
      movie = Movie.find_by(title: row['Movie'])
      next unless movie
      Review.create!(
        movie: movie,
        user: row['User'],
        stars: row['Stars'],
        review: row['Review']
      )
    end
  end
end 