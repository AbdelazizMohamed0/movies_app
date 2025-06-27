require 'rails_helper'

describe MoviesImportService do
  describe '.validate!' do
    it 'raises error for missing columns' do
      file = Tempfile.new(['movies', '.csv'])
      file.write("Title\n")
      file.rewind
      expect { described_class.validate!(file.path) }.to raise_error(/Missing required columns/)
      file.close
      file.unlink
    end
  end
end 