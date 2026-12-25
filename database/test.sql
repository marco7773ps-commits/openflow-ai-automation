DO $$
DECLARE
    result JSONB;
BEGIN

    -- Test 1: Existing booking
    result := booking_demo.get_booking(
        '{"booking_id":101}'::jsonb
    );

    IF result->>'ok' IS DISTINCT FROM 'true' THEN
        RAISE EXCEPTION 'Test 1 failed';
    END IF;

    -- Test 2: Nonexistent booking
    result := booking_demo.get_booking(
        '{"booking_id":99999}'::jsonb
    );

    IF result->>'code'
        IS DISTINCT FROM 'BOOKING_NOT_FOUND' THEN
        RAISE EXCEPTION 'Test 2 failed';
    END IF;

    -- Test 3: Cancelled booking lookup
    result := booking_demo.get_booking(
        '{"booking_id":103}'::jsonb
    );

    IF result->'data'->>'status'
        IS DISTINCT FROM 'cancelled' THEN
        RAISE EXCEPTION 'Test 3 failed';
    END IF;

    RAISE NOTICE 'All tests passed';

END;
$$;
