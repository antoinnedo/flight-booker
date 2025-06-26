class FlightsController < ApplicationController
  def index
    @airport_options = Airport.all.map { |a| [a.code, a.id] }
    @passenger_options = (1..4).map { |n| [n, n] }
    @date_options = Flight.order(:start_datetime).pluck(:start_datetime).map { |d| [d.strftime("%B %d, %Y"), d.to_date] }.uniq

    # Perform search if params are present
    if params[:departure_airport_id]
      @search_results = Flight.where(
        departure_airport_id: params[:departure_airport_id],
        arrival_airport_id: params[:arrival_airport_id],
        start_datetime: Flight.format_date(params[:date])..Flight.format_date(params[:date]).end_of_day
      )
    end
  end
end
