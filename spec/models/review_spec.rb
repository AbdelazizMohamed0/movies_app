require 'rails_helper'

describe Review, type: :model do
  it 'belongs to movie' do
    assoc = described_class.reflect_on_association(:movie)
    expect(assoc.macro).to eq :belongs_to
  end

  pending "add some examples to (or delete) #{__FILE__}"
end
