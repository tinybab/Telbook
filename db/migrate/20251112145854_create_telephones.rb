class CreateTelephones < ActiveRecord::Migration[7.0]
  def change
    create_table :telephones do |t|
      t.references :friend, null:false
      t.string :number
      t.boolean :mobile, default: false
      t.timestamps
    end
  end
end
