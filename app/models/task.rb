class Task < ApplicationRecord
  belongs_to :project , dependent: :destroy
  belongs_to :task , dependent: :destroy

  # validations 

  before_validation :set_status,on: :create

  validates :title,presece:true
  validates :status ,inclusion: {in: %w[pending in_progress completed]}

  private

  def set_status
    self.status ||="pending"
  end


end
