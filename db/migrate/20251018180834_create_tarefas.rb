class CreateTarefas < ActiveRecord::Migration[7.1]
  def change
    create_table :tarefas do |t|
      t.string :title
      t.text :description
      t.date :dateStart
      t.date :dateEnd
      t.boolean :finished

      t.timestamps
    end
  end
end
