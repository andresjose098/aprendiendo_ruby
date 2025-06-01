class CreateProducts < ActiveRecord::Migration[7.2]
  def change
    create_table :products do |t|
      t.string :name
      t.string :apellido
      t.string :telefono
      t.timestamps
    end
  end
end
