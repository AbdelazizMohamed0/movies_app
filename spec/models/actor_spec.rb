require 'rails_helper'

describe Actor, type: :model do
  it 'has many movie_actors' do
    assoc = described_class.reflect_on_association(:movie_actors)
    expect(assoc.macro).to eq :has_many
  end

  it 'has many movies through movie_actors' do
    assoc = described_class.reflect_on_association(:movies)
    expect(assoc.macro).to eq :has_many
    expect(assoc.options[:through]).to eq :movie_actors
  end

  it 'validates presence of name' do
    actor = Actor.new(name: nil)
    expect(actor).not_to be_valid
    expect(actor.errors[:name]).to include("can't be blank")
  end

  it 'validates uniqueness of name (case-insensitive)' do
    Actor.create!(name: 'UniqueName')
    actor = Actor.new(name: 'uniquename')
    expect(actor).not_to be_valid
    expect(actor.errors[:name]).to include("has already been taken")
  end

  describe '.search_by_name' do
    it 'returns matching actors' do
      actor = Actor.create!(name: 'Test Actor')
      expect(Actor.search_by_name('Test')).to include(actor)
    end
  end
end
