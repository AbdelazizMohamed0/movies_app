require 'csv'

class MoviesImportService
  REQUIRED_COLUMNS = ["Movie", "Description", "Year", "Director", "Actor", "Filming location", "Country"].freeze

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
      movie = Movie.find_or_create_by(
        title: row['Movie'],
        year: row['Year'],
        director: row['Director']
      ) do |m|
        m.description = row['Description']
      end

      actor = Actor.find_or_create_by(name: row['Actor'])
      MovieActor.find_or_create_by(movie: movie, actor: actor)

      location = FilmingLocation.find_or_create_by(
        name: row['Filming location'],
        country: row['Country']
      )
      MovieFilmingLocation.find_or_create_by(movie: movie, filming_location: location)
    end
  end
end