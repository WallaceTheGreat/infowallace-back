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

	# GET /api/v1/events/:id/picture
	def picture
		event = Event.find(params[:id])
		picture = event.event_pictures.first

		if picture.present?
			image_path = Rails.root.join("public", picture.img_path)
			if File.exist?(image_path)
				send_file image_path, type: "image/jpeg", disposition: "inline"
			else
				render json: { error: "File not found" }, status: :not_found
			end
		else
			render json: { error: "No picture found for this event" }, status: :not_found
		end
	end

	# POST /api/v1/events
	def create
		event = Event.new(event_params)

		if event.save
			if params[:img_path].present?
				EventPicture.create!(
					event: event,
					img_path: params[:img_path]
				)
			end

			render json: event, status: :created
		else
			render json: { errors: event.errors.full_messages }, status: :unprocessable_entity
		end
	end

	private

	def event_params
		params.require(:event).permit(
			:event_city_id,
			:created_by_id,
			:title,
			:description,
			:location,
			:lat_coord,
			:long_coord,
			:event_date
		)
	end
end
