class AddCaseInsensitiveAndTrgmIndexesToActors < ActiveRecord::Migration[8.0]
  def change
    # Enable pg_trgm extension for trigram indexes
    enable_extension 'pg_trgm' unless extension_enabled?('pg_trgm')

    # Remove old index if it exists
    remove_index :actors, :name if index_exists?(:actors, :name)

    # Add case-insensitive unique index
    add_index :actors, 'LOWER(name)', unique: true, name: 'index_actors_on_lower_name'

    # Add trigram GIN index for fast ILIKE search
    add_index :actors, :name, using: :gin, opclass: :gin_trgm_ops, name: 'index_actors_on_name_trgm'
  end
end
