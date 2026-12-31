require "../date"
require "../period"

module TCal
  # An interval between two `Date`.
  struct DatePeriod < Period(Date)
    # See `TimePeriod#each_month`.
    def each_month : Iterator(Date)
      to_time_period.each_month.map(&.to_date)
    end

    # See `TimePeriod#each_week`.
    def each_week(start_day : Time::DayOfWeek = :monday) : Iterator(Date)
      to_time_period.each_week(start_day).map(&.to_date)
    end

    # See `TimePeriod#split_at`.
    def split_at(start_day : Time::DayOfWeek = :monday) : Array(self)
      to_time_period.split_at(start_day).map(&.to_date_period)
    end

    # Converts this period to a `TimePeriod` as per `Date#to_time`.
    def to_time_period : TimePeriod
      TimePeriod.new(@start.to_time, @end.to_time)
    end
  end
end
