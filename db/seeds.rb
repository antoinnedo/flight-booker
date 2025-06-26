# Clear existing data
Airport.delete_all
Flight.delete_all

# Create Airports
airports = [
  { code: 'SFO' }, { code: 'NYC' }, { code: 'LAX' }, { code: 'ORD' },
  { code: 'ATL' }, { code: 'DEN' }
]
airports.each { |airport| Airport.create!(airport) }
puts "Created #{Airport.count} airports."

# Fetch created airports
sfo = Airport.find_by(code: 'SFO')
nyc = Airport.find_by(code: 'NYC')
lax = Airport.find_by(code: 'LAX')

# Create Flights
puts "Seeding flights..."
7.times do |i|
  # Create flights for the next 7 days from today
  flight_date = Time.now + i.days

  # SFO -> NYC
  Flight.create!(
    departure_airport: sfo,
    arrival_airport: nyc,
    start_datetime: flight_date.change(hour: 7, min: 30),
    duration: 300 # 5 hours in minutes
  )

  # NYC -> SFO
  Flight.create!(
    departure_airport: nyc,
    arrival_airport: sfo,
    start_datetime: flight_date.change(hour: 14, min: 0),
    duration: 330 # 5.5 hours in minutes
  )

  # LAX -> SFO
  Flight.create!(
    departure_airport: lax,
    arrival_airport: sfo,
    start_datetime: flight_date.change(hour: 10, min: 0),
    duration: 60 # 1 hour in minutes
  )
end

puts "Created #{Flight.count} flights."
