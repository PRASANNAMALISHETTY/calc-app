class CalculatorController < ApplicationController
  def index
  end

  def result
  num1 = params[:num1].to_f
  num2 = params[:num2].to_f

  @result =
    case params[:operation]
    when "add" then num1 + num2
    when "subtract" then num1 - num2
    when "multiply" then num1 * num2
    when "divide" then num2.zero? ? "Error: divide by zero" : num1 / num2
    end
  end
end
