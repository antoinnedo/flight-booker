Flight Booker
This project is a one-way flight booking application built with Ruby on Rails. It showcases a multi-step form process that allows users to search for flights, select a preferred option, and enter passenger information to finalize a booking.

The application is designed to demonstrate key Rails features such as complex form handling with dropdowns and nested attributes, database seeding, and managing data flow across multiple user steps.

How It Works
Flight Search: Users can search for available flights based on departure airport, arrival airport, number of passengers (1-4), and date of travel.

Flight Selection: The application displays a list of matching flights from which the user can select one using a radio button.

Passenger Information: After selecting a flight, the user is prompted to enter the name and email for each passenger in a nested form.

Booking Confirmation: After submitting passenger details, a confirmation page displays the complete booking information, including flight details and a list of all passengers.

Technology Stack
Backend: Ruby on Rails

Database: PostgreSQL

Frontend: ERB (Embedded Ruby)

Testing: (Not implemented in this version, but RSpec would be the next step)

Getting Started
These instructions will get you a copy of the project up and running on your local machine for development and testing purposes.

Prerequisites
Ruby (version 3.0.0 or newer)

Rails (version 7.0 or newer)

PostgreSQL

Installation
Clone the repository:

git clone https://github.com/YOUR_USERNAME/flight-booker.git
cd flight-booker

Install dependencies:

bundle install

Set up the database:
This command will create the database, run the migrations, and populate the database with sample Airport and Flight data.

rails db:setup

If you need to reset your database at any time, you can run rails db:seed:replant.

Run the Rails server:

rails server

View the application:
Open your web browser and navigate to http://localhost:3000.

Database Seeding
The application includes a seed file (db/seeds.rb) that populates the database with:

Several airports (SFO, NYC, LAX, etc.).

A series of flights between these airports for the next 7 days.

This provides the necessary data to test the search and booking functionality immediately after setup.
