# frozen_string_literal: true

class Supplier < ApplicationRecord
  has_one :account
  has_many :products
end
