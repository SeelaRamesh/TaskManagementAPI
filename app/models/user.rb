class User < ApplicationRecord
    validates :name,:email ,presence:true 
    validates :email, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }

    # Associations for user to projects and tasks

    has_many :projects ,  dependent: :destroy
    has_many :taks  ,  dependent: :destroy
    
end
