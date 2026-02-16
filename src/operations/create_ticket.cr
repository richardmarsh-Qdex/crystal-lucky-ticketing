class CreateTicket < Ticket::SaveOperation
  permit_columns event_id, user_email

  before_save do
    ticket_number.value = generate_ticket_number
    status.value = "confirmed"
    purchased_at.value = Time.utc
  end

  private def generate_ticket_number : String
    "TKT-#{Random.new.hex(8).upcase}"
  end
end
