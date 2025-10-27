class EmployeesController < ApplicationController
    before_action :authenticate_user!

    def index
         @employees=current_user.employees.page(params[:page]).per(5)
    end

    def new
        @employee=current_user.employees.build
    end

    def create
        @employee=current_user.employees.build(employee_params)
        if @employee.save
            flash[:notice]= "Employé enregistré avec succès"
            redirect_to gestion_path
        else
            flash[:alert] = "Erreur lors de l'enregistrement."
            render "new"
        end
    end

    def show
        @employee=current_user.employees.find(params[:id])
    end

    def edit
        @employee=current_user.employees.find(params[:id])
    end

    def update
        @employee=current_user.employees.find(params[:id])
        if @employee.update(employee_params)
            flash[:notice]= "Employé mis à jour avec succès"
            redirect_to gestion_path
        else
            flash[:alert] = "Erreur lors de la mise à jour."
            render "edit"
        end
    end

    def destroy
        @employee=current_user.employees.find(params[:id])
        if @employee.destroy
            flash[:notice]= "Employé supprimé avec succès"
        else
            flash[:alert] = "Erreur lors de la suppression."
        end
        redirect_to gestion_path
    end

    private
    def employee_params
        params.require(:employee).permit(:nom, :prenom, :poste, :salaire, :anciennete)
    end
end
