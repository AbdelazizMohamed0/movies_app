class ActorSerializer < ActiveModel::Serializer
  attributes :id, :name
  has_many :movies, serializer: ActorMovieSerializer
end
