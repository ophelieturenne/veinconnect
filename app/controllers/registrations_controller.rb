# app/controllers/registrations_controller.rb
class RegistrationsController < Devise::RegistrationsController
  # GET /sign_up/choose_type
  def choose_type
  end

  # GET /users/sign_up
  def new
    super do |resource|
      if params[:user_type] == 'donor'
        resource.is_donor = true
        resource.build_donor_profile if resource.donor_profile.nil?
      end
    end
  end
end
