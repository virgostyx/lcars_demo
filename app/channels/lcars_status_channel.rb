# app/channels/lcars_status_channel.rb
class LcarsStatusChannel < ApplicationCable::Channel
  def subscribed
    stream_from "lcars_status_#{params[:panel_id]}"
  end
end