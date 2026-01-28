class Ticket < BaseModel
  table :tickets do
    column event_id : Int64
    column user_email : String
    column ticket_number : String
    column status : String
    column purchased_at : Time
    belongs_to event : Event
  end
end
