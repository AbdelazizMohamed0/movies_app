class MovieRepository
  def self.with_average_stars
    Movie
      .left_joins(:reviews)
      .select('movies.*, AVG(reviews.stars) AS average_stars')
      .group('movies.id')
      .includes(:actors, :filming_locations)
      .order('average_stars DESC NULLS LAST')
  end
end 