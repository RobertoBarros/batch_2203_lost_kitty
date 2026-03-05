class Animal < ApplicationRecord
  KINDS = [ "dog", "cat", "horse", "fish", "turtle" ]

  validates :kind, :description, :address, :found_at, presence: true
  validates :kind, inclusion: { in: KINDS }
end
