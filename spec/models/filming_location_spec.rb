require 'rails_helper'

describe FilmingLocation, type: :model do
  it 'has many movie_filming_locations' do
    assoc = described_class.reflect_on_association(:movie_filming_locations)
    expect(assoc.macro).to eq :has_many
  end

  it 'has many movies through movie_filming_locations' do
    assoc = described_class.reflect_on_association(:movies)
    expect(assoc.macro).to eq :has_many
    expect(assoc.options[:through]).to eq :movie_filming_locations
  end

  pending "add some examples to (or delete) #{__FILE__}"
end
