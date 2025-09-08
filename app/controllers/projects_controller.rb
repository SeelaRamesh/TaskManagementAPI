class ProjectsController < ApplicationController

    before_action :set_project ,only:[:show,:update,:destroy]

    def index 
        @projects = current_user.projects.all 
        render json:@projects 
    end

    def show
        render json:@project,status: :ok
    end

    def update 
        if current_user.projects.update(@project)
            render json:{message:"Projct updatd successfully",project:@project}
        else
            render json:@project.errors.full_messages, status: :unproccesable_entity

        end
    end

    def destroy
        @project.destroy
        render plain:"Deletion successful." 
    end





    private

    def set_project
        @project = current_user.projects.find(params[:id])
    end

    def project_params
        params.require(:project).permit(:title, :description)
    end
end
