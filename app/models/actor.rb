class Actor < ApplicationRecord
  has_many :movie_actors
  has_many :movies, through: :movie_actors

  validates :name, presence: true, uniqueness: { case_sensitive: false }
  scope :search_by_name, ->(query) { where('name ILIKE ?', "%#{query}%") }
end
