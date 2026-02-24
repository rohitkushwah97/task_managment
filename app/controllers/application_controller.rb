class ApplicationController < ActionController::API
	before_action :authenticate_user!
	attr_reader :current_user

	private 

	def authenticate_user!
		header = request.headers['Authorization']

		if header
			token = header.split(' ').last
			@current_user = User.find_by(auth_token: token)
		end 
		render json: { error: "Unauthorized" }, status: :unauthorized unless @current_user
	end	
end
