class Api::V1::EventPicturesController < ApplicationController
	# GET /api/v1/events/:event_id/pictures
	def index
		event = Event.find(params[:event_id])
		pictures = event.event_pictures

		pictures_json = pictures.map do |pic|
			{
				id: pic.id,
				url: "#{request.base_url}/#{pic.img_path}",
				created_at: pic.created_at
			}
		end

		render json: pictures_json
	end
end
