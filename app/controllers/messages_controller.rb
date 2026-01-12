class MessagesController < ApplicationController
  before_action :set_room, only: %i[new create]
  def new
    @message = @room.messages.new
  end

  def create
    @message = @room.messages.create! message_params

    respond_to do |f|
      f.turbo_stream
      f.html { redirect_to @room }
    end
  end




  private
    def message_params
      params.expect(message: %w[content])
    end



    def set_room
      @room = Room.find(params[:room_id])
    end
end
