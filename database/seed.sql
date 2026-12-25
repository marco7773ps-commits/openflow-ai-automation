-- Fictional booking records for development and testing

INSERT INTO booking_demo.bookings
    (booking_id, booking_date, status)
VALUES
    (101, '2027-01-05', 'confirmed'),
    (102, '2027-01-06', 'pending'),
    (103, '2027-01-07', 'cancelled'),
    (104, '2027-01-08', 'confirmed'),
    (105, '2027-01-09', 'pending')
ON CONFLICT (booking_id) DO NOTHING;

-- Synchronize the ID sequence
SELECT setval(
    pg_get_serial_sequence(
        'booking_demo.bookings', 'booking_id'
    ),
    (SELECT MAX(booking_id)
     FROM booking_demo.bookings)
);
