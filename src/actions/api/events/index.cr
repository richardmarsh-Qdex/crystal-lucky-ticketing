class Api::Events::Index < ApiAction
  get "/api/events" do
    events = EventQuery.new
    json EventsSerializer.new(events)
  end
end
