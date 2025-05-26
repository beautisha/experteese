class Api::ApiController < ApplicationController
  include WorkImage
  def next_image
      current_index = params[:index].to_i
      theme_id = params[:theme_id].to_i
      length = params[:length].to_i
      logger.info "lfff
#{theme_id.inspect} "
      logger.info "laaa
#{current_index.inspect} "
      new_image_index = next_index(current_index, length)
      logger.info "laaa
#{new_image_index.inspect} "
      next_image_data = show_image(theme_id, new_image_index)

      respond_to do |format|
        if new_image_index.blank?
          format.html{render nothing: true, status:
            :unprocessable_entity}
          format.json {}
        else
          format.html{render display_theme_path, status:
            :successfully}
          format.json{render json:
                               {new_image_index: next_image_data[:index],
                                name: next_image_data[:name],
                                file: next_image_data[:file],
                                image_id: next_image_data[:image_id],
                                user_valued: next_image_data[:user_valued],
                                common_ave_value:
                                  next_image_data[:common_ave_value],
                                value: next_image_data[:value],
                                status: :successfully,
                                notice: 'Successfully listed to next'} }
        end
      end
    end

  def prev_image
    current_index = params[:index].to_i
    theme_id = params[:theme_id].to_i
    length = params[:length].to_i
    logger.info "lfff
#{theme_id.inspect} "
    logger.info "laaa
#{current_index.inspect} "
    new_image_index = prev_index(current_index, length)
    logger.info "laaa
#{new_image_index.inspect} "
    next_image_data = show_image(theme_id, new_image_index)

    respond_to do |format|
      if new_image_index.blank?
        format.html{render nothing: true, status:
          :unprocessable_entity}
        format.json {}
      else
        format.html{render display_theme_path, status:
          :successfully}
        format.json{render json:
                             {new_image_index: next_image_data[:index],
                              name: next_image_data[:name],
                              file: next_image_data[:file],
                              image_id: next_image_data[:image_id],
                              user_valued: next_image_data[:user_valued],
                              common_ave_value:
                                next_image_data[:common_ave_value],
                              value: next_image_data[:value],
                              status: :successfully,
                              notice: 'Successfully listed to next'} }
      end
    end
  end
end
