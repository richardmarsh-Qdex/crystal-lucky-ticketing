class Api::Events::Create < ApiAction
  post "/api/events" do
    CreateEvent.create(params) do |operation, event|
      if event
        json EventSerializer.new(event), status: 201
      else
        json({errors: operation.errors}, status: 422)
      end
    end
  end
end
