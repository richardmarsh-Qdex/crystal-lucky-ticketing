class Api::Tickets::Create < ApiAction
  post "/api/tickets" do
    CreateTicket.create(params) do |operation, ticket|
      if ticket
        json TicketSerializer.new(ticket), status: 201
      else
        json({errors: operation.errors}, status: 422)
      end
    end
  end
end
