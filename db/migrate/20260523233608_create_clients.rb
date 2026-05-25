class CreateClients < ActiveRecord::Migration[8.1]
  def change
    create_table :clients do |t|
      t.string :name, null: false
      t.string :razao_social
      t.string :cnpj
      t.string :inscricao_estadual
      t.string :phone
      t.integer :client_type, null: false

      t.timestamps
    end

    add_index :clients, :cnpj, unique: true
  end
end
