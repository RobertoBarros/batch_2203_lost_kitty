class CreateAnimals < ActiveRecord::Migration[8.1]
  def change
    create_table :animals do |t|
      t.string :kind
      t.text :description
      t.string :address
      t.date :found_at

      t.timestamps
    end
  end
end
