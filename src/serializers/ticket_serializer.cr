class TicketSerializer < Lucky::Serializer
  def initialize(@ticket : Ticket)
  end

  def render
    {
      id: @ticket.id,
      event_id: @ticket.event_id,
      user_email: @ticket.user_email,
      ticket_number: @ticket.ticket_number,
      status: @ticket.status,
      purchased_at: @ticket.purchased_at
    }
  end
end
