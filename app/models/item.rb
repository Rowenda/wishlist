class Item < ApplicationRecord
  belongs_to :gift_list

  validates :name, presence: true
  validates :gift_list, presence: true
end
