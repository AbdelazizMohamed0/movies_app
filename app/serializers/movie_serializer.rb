class MovieSerializer < ActiveModel::Serializer
  attributes :id, :title, :description, :year, :director, :average_stars

  has_many :actors
  has_many :filming_locations

  def average_stars
    if object.respond_to?(:average_stars) && object.average_stars
      object.average_stars.to_f
    else
      object.reviews.average(:stars)&.to_f
    end
  end
end
