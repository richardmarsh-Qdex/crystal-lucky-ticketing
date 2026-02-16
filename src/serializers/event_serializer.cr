class EventSerializer < Lucky::Serializer
  def initialize(@event : Event)
  end

  def render
    {
      id: @event.id,
      name: @event.name,
      description: @event.description,
      venue: @event.venue,
      start_time: @event.start_time,
      end_time: @event.end_time,
      price: @event.price,
      capacity: @event.capacity,
      available_tickets: @event.available_tickets
    }
  end
end
