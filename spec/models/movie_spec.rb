require 'rails_helper'

describe Movie, type: :model do
  it 'has many movie_actors' do
    assoc = described_class.reflect_on_association(:movie_actors)
    expect(assoc.macro).to eq :has_many
  end

  it 'has many actors through movie_actors' do
    assoc = described_class.reflect_on_association(:actors)
    expect(assoc.macro).to eq :has_many
    expect(assoc.options[:through]).to eq :movie_actors
  end

  it 'has many reviews' do
    assoc = described_class.reflect_on_association(:reviews)
    expect(assoc.macro).to eq :has_many
  end

  it 'has many movie_filming_locations' do
    assoc = described_class.reflect_on_association(:movie_filming_locations)
    expect(assoc.macro).to eq :has_many
  end

  it 'has many filming_locations through movie_filming_locations' do
    assoc = described_class.reflect_on_association(:filming_locations)
    expect(assoc.macro).to eq :has_many
    expect(assoc.options[:through]).to eq :movie_filming_locations
  end
end
