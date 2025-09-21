class UsersController < ApplicationController
  def new
    @user = User.new
  end

  def new_with_form_tag
    @user = User.new
  end

  def new_with_form_with
    @user = User.new
  end

  def create
    user_params_filtered = user_params.except(:form_type)
    form_type = params[:user][:form_type]
    @user = User.new(user_params_filtered)

    if @user.save
      redirect_to new_user_path, notice: 'User was successfully created.'
    else
      Rails.logger.debug "DEBUG: @user.errors.any? = #{@user.errors.any?}"
      Rails.logger.debug "DEBUG: @user.errors = #{@user.errors.inspect}"
      Rails.logger.debug "DEBUG: form_type = #{form_type}"
      case params[:user][:form_type]
      when "form_with"
        render :new_with_form_with
      when "form_tag"
        render :new_with_form_tag
      else 
        render :new
      end
    end
  end

  def edit
    @user = User.find(params[:id])
  end

  def update
    @user = User.find(params[:id])
    if @user.update(user_params)
      redirect_to edit_user_path(@user), 'User was successfully updated.'
    else
      render :edit
    end
  end

  private

  def user_params
    params.require(:user).permit(:username, :email, :password, :form_type)
  end
end
