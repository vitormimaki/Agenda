class Tarefa < ApplicationRecord
  validates :title, presence: true, length: { minimum: 5, maximum: 15 }
  validates :description, presence: true, length: { minimum: 5, maximum: 50 }
  validates :dateStart, presence: true
  validates :dateEnd, presence: true, comparison: { greater_than_or_equal_to: :dateStart }

  validate :finishedValid
  validate :date_start_cannot_be_in_the_past

  private

  def date_start_cannot_be_in_the_past
    return unless dateStart.present?

    # Caso 1: data de início antes da data atual
    if respond_to?(:created_at) && dateStart < Date.today
      errors.add(:dateStart, "não pode ser anterior à data atual")
    end

    # Caso 2: data de início antes da data de criação (se created_at existir)
    if respond_to?(:created_at) && created_at.present? && dateStart < created_at.to_date
      errors.add(:dateStart, "não pode ser anterior à data de criação (#{created_at.to_date})")
    end
  end

  def finishedValid
    if dateEnd.present? && finished && Date.today > dateEnd
      errors.add(:dateEnd, "não pode ser anterior à data atual")
    end
  end
end
