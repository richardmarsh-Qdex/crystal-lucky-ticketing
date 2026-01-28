# Event Ticketing System - Crystal + Lucky

An event ticketing system built with Crystal and Lucky framework.

## Features

- Event creation and management
- Ticket purchasing
- Ticket number generation
- Availability tracking
- RESTful API endpoints

## Installation

```bash
shards install
```

## Configuration

Set up your database in `config/database.cr`:

```crystal
AppDatabase.configure do |settings|
  settings.uri = ENV["DATABASE_URL"]? || "postgres://user:password@localhost:5432/ticketing"
end
```

## Running

```bash
# Development
lucky dev

# Production
lucky build
```

## API Endpoints

- GET /api/events - Get all events
- POST /api/events - Create event
- GET /api/tickets - Get all tickets
- POST /api/tickets - Purchase ticket

## Tech Stack

- Crystal
- Lucky Framework
- PostgreSQL
