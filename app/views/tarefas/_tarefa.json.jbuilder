json.extract! tarefa, :id, :title, :description, :dateStart, :dateEnd, :finished, :created_at, :updated_at
json.url tarefa_url(tarefa, format: :json)
