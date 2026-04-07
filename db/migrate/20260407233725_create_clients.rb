class CreateClients < ActiveRecord::Migration[8.1]
  def change
    create_table :clients do |t|
      t.string :name
      t.string :cpf, null: false, index: { unique: true }
      t.string :phone_number
      t.string :zip_code
      t.string :address
      t.string :reference_point
      t.string :house_number

      t.timestamps
    end
  end
end
