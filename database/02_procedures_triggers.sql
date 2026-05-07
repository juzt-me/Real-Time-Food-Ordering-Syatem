-- ============================================================
-- TRIGGERS - Auto-update updated_at timestamps
-- PostgreSQL uses trigger functions
-- ============================================================

CREATE OR REPLACE FUNCTION fn_set_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Attach trigger to each table
CREATE OR REPLACE TRIGGER trg_users_updated
    BEFORE UPDATE ON users
    FOR EACH ROW EXECUTE FUNCTION fn_set_updated_at();

CREATE OR REPLACE TRIGGER trg_menu_updated
    BEFORE UPDATE ON menu_items
    FOR EACH ROW EXECUTE FUNCTION fn_set_updated_at();

CREATE OR REPLACE TRIGGER trg_orders_updated
    BEFORE UPDATE ON orders
    FOR EACH ROW EXECUTE FUNCTION fn_set_updated_at();

CREATE OR REPLACE TRIGGER trg_bookings_updated
    BEFORE UPDATE ON bookings
    FOR EACH ROW EXECUTE FUNCTION fn_set_updated_at();

-- ============================================================
-- STORED PROCEDURES (PostgreSQL functions)
-- ============================================================

-- Place Order
CREATE OR REPLACE FUNCTION sp_place_order(
    p_user_id  BIGINT,
    p_notes    VARCHAR
) RETURNS BIGINT AS $$
DECLARE
    v_order_id BIGINT;
BEGIN
    INSERT INTO orders (user_id, total, status, notes)
    VALUES (p_user_id, 0, 'PENDING', p_notes)
    RETURNING id INTO v_order_id;

    RETURN v_order_id;
END;
$$ LANGUAGE plpgsql;

-- Update Order Status
CREATE OR REPLACE FUNCTION sp_update_order_status(
    p_order_id BIGINT,
    p_status   VARCHAR
) RETURNS VOID AS $$
BEGIN
    UPDATE orders SET status = p_status WHERE id = p_order_id;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Order not found: %', p_order_id;
    END IF;
END;
$$ LANGUAGE plpgsql;

-- Book Table
CREATE OR REPLACE FUNCTION sp_book_table(
    p_user_id  BIGINT,
    p_date     DATE,
    p_time     VARCHAR,
    p_seats    INTEGER
) RETURNS BIGINT AS $$
DECLARE
    v_booked     INTEGER;
    v_max_seats  CONSTANT INTEGER := 50;
    v_booking_id BIGINT;
BEGIN
    SELECT COALESCE(SUM(seats), 0)
    INTO v_booked
    FROM bookings
    WHERE book_date = p_date
      AND book_time = p_time
      AND status = 'CONFIRMED';

    IF (v_booked + p_seats) > v_max_seats THEN
        RAISE EXCEPTION 'Not enough seats available for this slot';
    END IF;

    INSERT INTO bookings (user_id, book_date, book_time, seats, status)
    VALUES (p_user_id, p_date, p_time, p_seats, 'CONFIRMED')
    RETURNING id INTO v_booking_id;

    RETURN v_booking_id;
END;
$$ LANGUAGE plpgsql;

-- Get Available Seats
CREATE OR REPLACE FUNCTION fn_available_seats(
    p_date DATE,
    p_time VARCHAR
) RETURNS INTEGER AS $$
DECLARE
    v_booked INTEGER;
BEGIN
    SELECT COALESCE(SUM(seats), 0)
    INTO v_booked
    FROM bookings
    WHERE book_date = p_date
      AND book_time = p_time
      AND status = 'CONFIRMED';

    RETURN 50 - v_booked;
END;
$$ LANGUAGE plpgsql;
