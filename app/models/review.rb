class Review < ApplicationRecord
  # Uma avaliação pertence a um restaurante
  belongs_to :restaurant
  # Regras da Avaliação
  validates :content, :rating, presence: true
   # o rating deve ser inteiro e um valor entre 0 e 5
  validates :rating, numericality: { only_integer: true, in: 0..5 }
end
