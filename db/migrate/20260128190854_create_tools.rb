class CreateTools < ActiveRecord::Migration[8.1]
  def change
    create_table :tools do |t|
      t.string :name
      t.string :serial_number
      t.string :status
      t.text :notes

      t.timestamps
    end
  end
end
