class RegistrationsController < Devise::RegistrationsController
    def create
      super do |resource|
        if params[:user][:role]
          resource.add_role(params[:user][:role])
        end
      end
    end
  end