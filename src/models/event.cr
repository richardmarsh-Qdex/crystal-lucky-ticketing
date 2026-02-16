class Event < BaseModel
  table :events do
    column name : String
    column description : String
    column venue : String
    column start_time : Time
    column end_time : Time
    column price : Float64
    column capacity : Int32
    column available_tickets : Int32
  end
end
