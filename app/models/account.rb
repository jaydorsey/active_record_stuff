# frozen_string_literal: true

class Account < ApplicationRecord
  belongs_to :supplier, optional: true
end
