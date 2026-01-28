class CreateEvent < Event::SaveOperation
  permit_columns name, description, venue, start_time, end_time, price, capacity

  before_save do
    available_tickets.value = capacity.value
  end
end
