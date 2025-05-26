class WorkController < ApplicationController
  delegate :image_data, to: :helpers
  include WorkImage
  skip_before_action :verify_authenticity_token, only: [:choose_theme]
  def index
    @images_count = Image.all.count
    # @selected_theme = "Select theme to leave your answer"
    @selected_theme = t(".def_select_theme")
    @selected_image_name = 'радуга'
    @values_qty = Value.all.count
    @current_locale = I18n.locale
    session[:selected_theme_id] = @selected_theme # to display nothing
  end


  def choose_theme
    @themes = Theme.all.pluck(:name)
    respond_to do |format|
      format.js
      format.html
    end
  end

  def display_theme
    @image_data = {}
    I18n.locale = session[:current_locale]
    logger.info "#{params[:theme]}"
    #current_user_id = current_user.id
    if (params[:theme] == "-----" || params[:theme] == "Выберите тему для оценки" || params[:theme] == "Select theme to leave your answer" || params[:theme] == "") #.blank?
      theme = "Select theme to leave your answer"
      theme_id = 1
      values_qty = Value.all.count.round
      data = { index: 0, name: 'радуга', values_qty: values_qty,
               file: 'raduga5.jpg', image_id: 4,
               #current_user_id: current_user_id, user_valued: false,
               common_ave_value: 0, value: 0 }
    else
      theme = params[:theme]
      theme_id = Theme.find_theme_id(theme).first.id
      data = show_image(theme_id, 0)
    end
    session[:selected_theme_id] = theme_id
    @image_data = image_data(theme, data)

    respond_to do |format|
      format.js
      format.html
    end
  end

end
