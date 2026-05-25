class Client < ApplicationRecord
  normalizes :cnpj, with: ->(cnpj) { cnpj.gsub(/\D/, "") }
  normalizes :inscricao_estadual, with: ->(ie) { ie.gsub(/\D/, "") }

  enum :client_type, { esfiha: 0, pasta: 1 }

  validates :name, presence: true
  validates :client_type, presence: true
  validates :cnpj, uniqueness: true,
                    format: { with: /\A\d{14}\z/, message: "Deve ter 14 digitos" },
                    allow_nil: true
  validates :inscricao_estadual, format: { with: /\A\d{8,14}\z/ }, allow_nil: true
end
