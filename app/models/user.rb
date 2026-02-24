class User < ApplicationRecord
	has_secure_password

	has_many :tasks, dependent: :destroy
	
	enum role: { user: 0, admin: 1 }
	
	validates :email, presence: true, uniqueness: true

	before_create :generate_auth_token

	private 

	def generate_auth_token
		self.auth_token = SecureRandom.hex(20)
	end

end
