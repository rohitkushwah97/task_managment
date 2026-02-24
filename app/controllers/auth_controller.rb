class AuthController < ApplicationController
	skip_before_action :authenticate_user!
	
	def signup
		user = User.new(user_params)

		if user.save
			render json: { auth_token: user.auth_token }, status: :created
		else
			render json: { error: user.errors.full_messages }, status: :unprocessable_entity
		end 

	end

	def login
		user = User.find_by(email: params[:email])

		if user.authenticate(params[:password])
			render json: { auth_token: user.auth_token }, status: :ok
		else
			render json: { error: "Invalid credentials" }, status: :unauthorized
		end
	end

	private

	def user_params
		params.permit(:email, :name, :password, :role)
	end

end
