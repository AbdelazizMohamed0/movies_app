class ActorMovieSerializer < ActiveModel::Serializer
  attributes :id, :title, :year, :director
end
