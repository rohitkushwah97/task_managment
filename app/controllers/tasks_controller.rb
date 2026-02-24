class TasksController < ApplicationController

	def index
		tasks = current_user.admin? ? Task.all : current_user.tasks
		tasks = tasks.includes(:user).page(params[:page]).per(params[:per_page] || 5)
		
		render json: tasks

	end

	def show 
		task = find_task
		return unless task
		render json: taks
	end 

	def create
		task = current_user.admin? ? Task.new(task_params) : current_user.tasks.new(task_params)
		if task.save
			render json: task, status: :created
		else
			render json: {error: task.errors.full_messages.first}, status: :unprocessable_entity
		end
	end

	def update
		task = find_task
		return unless task
		if task.update(task_params)
			render json: task
		else
			render json: { error: task.errors.full_messages.first}, status: :unprocessable_entity
		end
	end

	def destroy
		return render json: { error: "Forbidden" }, status: :forbidden unless current_user.admin?
		task = Task.find(params[:id])
		task.destroy
		head :no_content
	end

	private

	def find_task
		task = Task.find(params[:id])
		unless current_user.admin? || task.user_id == current_user.id
			render json: { error: "Forbidden" }, status: :forbidden
			return nil
		end
		task
		rescue ActiveRecord::RecordNotFound
		render json: { error: "Not Found" }, status: :not_found
	end

	def task_params
		params.permit(:title, :description, :status, :due_date, :user_id)
	end 
end


