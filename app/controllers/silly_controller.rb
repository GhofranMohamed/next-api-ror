class SillyController < ApplicationController
  def fun
    render text: allowed_silly_params
    render json: params
  end

  def more_fun
    render json: params.extract_value(:id) ## for composite params 4_2 become ["4", "2"]
  end

  private
  def allowed_silly_params
    params.expect(:status)
  end
end
