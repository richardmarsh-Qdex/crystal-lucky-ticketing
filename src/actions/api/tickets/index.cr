class Api::Tickets::Index < ApiAction
  get "/api/tickets" do
    tickets = TicketQuery.new
    json TicketsSerializer.new(tickets)
  end
end
