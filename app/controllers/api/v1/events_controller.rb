class Api::V1::EventsController < ApplicationController
  # GET /api/v1/events
  def index
    events = Event.all
    render json: events
  end
end
