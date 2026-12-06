/*
PART 5 – SQL DATA VERIFICATION
Run the assessment-provided CREATE TABLE and INSERT statements first.
This file contains the four required queries and the data-audit queries.
*/

-- QUERY 1: Every room, confirmed booking count and total booked value; show zero when none.
SELECT r.id, r.room_number, r.room_type,
       COUNT(b.id) AS confirmed_bookings,
       COALESCE(SUM(b.totalprice), 0) AS total_booked_value
FROM rooms r
LEFT JOIN bookings b
  ON r.id = b.room_id AND LOWER(b.status) = 'confirmed'
GROUP BY r.id, r.room_number, r.room_type
ORDER BY r.id;

-- QUERY 2: Guests with more than one booking, using GROUP BY and HAVING.
SELECT g.id, g.firstname, g.lastname, COUNT(b.id) AS total_bookings
FROM guests g
JOIN bookings b ON g.id = b.guest_id
GROUP BY g.id, g.firstname, g.lastname
HAVING COUNT(b.id) > 1
ORDER BY total_bookings DESC;

-- QUERY 3: Rooms free every night from 2026-03-12 to the morning of 2026-03-14.
-- Checkout on March 12 frees the room that day.
SELECT r.id, r.room_number, r.room_type
FROM rooms r
WHERE NOT EXISTS (
  SELECT 1 FROM bookings b
  WHERE b.room_id = r.id
    AND LOWER(b.status) = 'confirmed'
    AND b.checkin < DATE '2026-03-14'
    AND b.checkout > DATE '2026-03-12'
)
ORDER BY r.id;

-- QUERY 4: Number of confirmed booking nights per room in March 2026.
SELECT r.id, r.room_number, r.room_type,
       COALESCE(SUM(CASE WHEN b.id IS NOT NULL THEN
         GREATEST(0, LEAST(b.checkout, DATE '2026-04-01')
                       - GREATEST(b.checkin, DATE '2026-03-01'))
         ELSE 0 END), 0) AS nights_booked
FROM rooms r
LEFT JOIN bookings b
  ON r.id = b.room_id
 AND LOWER(b.status) = 'confirmed'
 AND b.checkout > b.checkin
GROUP BY r.id, r.room_number, r.room_type
ORDER BY r.id;

-- DATA AUDIT 1: Invalid booking dates (booking 3 and booking 4).
SELECT id, room_id, guest_id, checkin, checkout, status
FROM bookings WHERE checkout <= checkin;

-- DATA AUDIT 2: Bookings referencing rooms that do not exist (booking 6 -> room 9).
SELECT b.id AS booking_id, b.room_id, b.guest_id, b.checkin, b.checkout
FROM bookings b LEFT JOIN rooms r ON b.room_id = r.id
WHERE r.id IS NULL;

-- DATA AUDIT 3: Bookings referencing guests that do not exist (booking 7 -> guest 42).
SELECT b.id AS booking_id, b.guest_id, b.room_id
FROM bookings b LEFT JOIN guests g ON b.guest_id = g.id
WHERE g.id IS NULL;

-- DATA AUDIT 4: Duplicate room numbers (room number 101).
SELECT room_number, COUNT(*) AS duplicate_count
FROM rooms GROUP BY room_number HAVING COUNT(*) > 1;

-- DATA AUDIT 5: Zero or negative room prices (room 203 has price 0).
SELECT id, room_number, room_type, price_per_night
FROM rooms WHERE price_per_night <= 0;

-- DATA AUDIT 6: Invalid guest email format (guest 5).
SELECT id, firstname, lastname, email
FROM guests
WHERE email !~ '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$';

-- DATA AUDIT 7: Missing room price (room 202).
SELECT id, room_number, room_type, price_per_night
FROM rooms WHERE price_per_night IS NULL;

-- DATA AUDIT 8: Payments linked to bookings that do not exist (payment 7 -> booking 15).
SELECT p.id AS payment_id, p.booking_id, p.amount, p.status
FROM payments p LEFT JOIN bookings b ON p.booking_id = b.id
WHERE b.id IS NULL;

-- DATA AUDIT 9: More than one captured payment for a booking (booking 2).
SELECT booking_id, COUNT(*) AS captured_payment_count, SUM(amount) AS total_captured
FROM payments
WHERE LOWER(status) = 'captured'
GROUP BY booking_id
HAVING COUNT(*) > 1
ORDER BY booking_id;

-- DATA AUDIT 10: Messages linked to guests that do not exist (message 3 -> guest 99).
SELECT m.id AS message_id, m.guest_id, m.subject
FROM messages m LEFT JOIN guests g ON m.guest_id = g.id
WHERE m.guest_id IS NOT NULL AND g.id IS NULL;

-- DATA AUDIT 11: Captured payment amount differs from booking total (payment 5 / booking 8).
SELECT p.id AS payment_id, p.booking_id,
       p.amount AS payment_amount, b.totalprice AS booking_amount
FROM payments p JOIN bookings b ON p.booking_id = b.id
WHERE LOWER(p.status) = 'captured' AND p.amount <> b.totalprice;

-- DATA AUDIT 12: Inconsistent booking status capitalization (booking 8).
SELECT id, room_id, guest_id, status
FROM bookings WHERE status <> LOWER(status);

-- DATA AUDIT 13: Possible duplicate guests by normalized name and phone (Rahul Verma).
SELECT LOWER(firstname) AS firstname, LOWER(lastname) AS lastname,
       phone, COUNT(*) AS record_count
FROM guests
GROUP BY LOWER(firstname), LOWER(lastname), phone
HAVING COUNT(*) > 1;

-- DATA AUDIT 14: Zero or negative payment amounts (no rows in supplied sample data).
SELECT id, booking_id, amount, status
FROM payments WHERE amount <= 0;
