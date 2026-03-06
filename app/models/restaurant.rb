class Restaurant < ApplicationRecord
  CATEGORIES = ["chinese", "italian", "japanese", "french", "belgian"]
  # Um restaurante tem muitas avaliações
  has_many :reviews, dependent: :destroy

  # Validações do Restaurante; estes campos são obrigatórios
  validates :name, :address, :category, presence: true

  # Validação de inclusão: A categoria DEVE estar na lista que definimos acima
  validates :category, inclusion: { in: CATEGORIES }
end
