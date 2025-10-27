class CreateEmployees < ActiveRecord::Migration[8.0]
  def change
    create_table :employees do |t|
      t.string :nom
      t.string :prenom
      t.string :poste
      t.integer :salaire
      t.integer :anciennete

      t.timestamps
    end
  end
end
