class Project < ApplicationRecord

  validates :title,presece:true,length:{minimum:20,maximum:50}
  validates :description , presence:true,length:{minimum:30,maximum:255}

  belongs_to :user
  has_many :tasks , dependent: :destroy

end
