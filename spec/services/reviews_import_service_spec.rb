require 'rails_helper'

describe ReviewsImportService do
  describe '.validate!' do
    it 'raises error for missing columns' do
      file = Tempfile.new(['reviews', '.csv'])
      file.write("Movie\n")
      file.rewind
      expect { described_class.validate!(file.path) }.to raise_error(/Missing required columns/)
      file.close
      file.unlink
    end
  end
end 