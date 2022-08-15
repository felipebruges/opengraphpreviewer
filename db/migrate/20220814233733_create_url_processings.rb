class CreateUrlProcessings < ActiveRecord::Migration[7.0]
  def change
    create_table :url_processings do |t|
      t.string :input_url
      t.integer :status, default: 0
      t.string :og_image_url

      t.timestamps
    end
  end
end
