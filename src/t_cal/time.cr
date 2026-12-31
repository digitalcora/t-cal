require "./date"

# Additions to the standard library's `Time` module.
struct Time
  # Gets the date of this time as a `Date`.
  def to_date : Date
    Date.new(date)
  end

  # Formats this time as an iCal `DATE-TIME` value.
  def to_ical : String
    to_utc.to_s("%Y%m%dT%H%M%SZ")
  end

  enum DayOfWeek
    # Overload of `#value` that allows specifying what day weeks are considered
    # to start on.
    def value(start_day : Time::DayOfWeek) : Int32
      (value - start_day.value) % 7 + 1
    end
  end
end
