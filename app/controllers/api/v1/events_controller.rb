class Api::V1::EventsController < ApplicationController
    # GET /api/v1/events
    def index
        if params[:city_id]
            @events = Event.where(event_city_id: params[:city_id])
        else
            @events = Event.all
        end

        if params[:future] == "true"
            @events = @events.where("event_date >= ?", Time.current)
        end

        render json: @events.order(:event_date)
    end
end
