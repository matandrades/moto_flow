class Client < ApplicationRecord
  validates :name, presence: true
  validates :phone_number, presence: true
  validates :zip_code, presence: true
  validates :address, presence: true
  validates :house_number, presence: true
  validates :cpf, presence: true, uniqueness: { message: "CPF já cadastrado!" }
end
