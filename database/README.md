# Database Setup

OpenFlow AI Automation uses PostgreSQL for booking
data retrieval.

## Requirements

- PostgreSQL or Supabase
- n8n PostgreSQL credentials
- A dedicated database schema
- A compatible booking lookup function

## Required Function

    booking_demo.get_booking(jsonb)

## Input Example

    {"booking_id": 123}

## Expected Success Response

    {
      "ok": true,
      "code": "BOOKING_FOUND",
      "data": {"booking_id": 123}
    }

## Security

- Never commit database passwords or API keys.
- Use least-privilege database permissions.
- Authenticate all webhook requests.
- Enforce customer authorization before returning data.

## Current Status

The database function contract is documented.
The database schema and function implementation
are not yet included.
