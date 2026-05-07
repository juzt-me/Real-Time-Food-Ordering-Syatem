-- ============================================================
-- CANTEEN FOOD ORDERING SYSTEM - PostgreSQL SCHEMA
-- ============================================================

-- USERS TABLE
CREATE TABLE IF NOT EXISTS users (
    id          BIGSERIAL PRIMARY KEY,
    name        VARCHAR(100)  NOT NULL,
    email       VARCHAR(150)  NOT NULL UNIQUE,
    password    VARCHAR(255)  NOT NULL,
    role        VARCHAR(20)   NOT NULL DEFAULT 'USER' CHECK (role IN ('USER','ADMIN')),
    created_at  TIMESTAMP     NOT NULL DEFAULT NOW(),
    updated_at  TIMESTAMP     NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_users_email ON users(email);

-- MENU_ITEMS TABLE
CREATE TABLE IF NOT EXISTS menu_items (
    id           BIGSERIAL PRIMARY KEY,
    name         VARCHAR(150)  NOT NULL,
    description  VARCHAR(500),
    price        NUMERIC(10,2) NOT NULL,
    category     VARCHAR(50)   NOT NULL CHECK (category IN ('VEG','NON_VEG','DRINKS','SNACKS','DESSERTS')),
    image_url    VARCHAR(500),
    available    SMALLINT      NOT NULL DEFAULT 1 CHECK (available IN (0,1)),
    created_at   TIMESTAMP     NOT NULL DEFAULT NOW(),
    updated_at   TIMESTAMP     NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_menu_category  ON menu_items(category);
CREATE INDEX IF NOT EXISTS idx_menu_available ON menu_items(available);

-- ORDERS TABLE
CREATE TABLE IF NOT EXISTS orders (
    id          BIGSERIAL PRIMARY KEY,
    user_id     BIGINT        NOT NULL REFERENCES users(id),
    total       NUMERIC(10,2) NOT NULL,
    status      VARCHAR(30)   NOT NULL DEFAULT 'PENDING' CHECK (status IN ('PENDING','PREPARING','READY','COMPLETED','CANCELLED')),
    notes       VARCHAR(500),
    created_at  TIMESTAMP     NOT NULL DEFAULT NOW(),
    updated_at  TIMESTAMP     NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_orders_user   ON orders(user_id);
CREATE INDEX IF NOT EXISTS idx_orders_status ON orders(status);

-- ORDER_ITEMS TABLE
CREATE TABLE IF NOT EXISTS order_items (
    id          BIGSERIAL PRIMARY KEY,
    order_id    BIGINT        NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    item_id     BIGINT        NOT NULL REFERENCES menu_items(id),
    quantity    INTEGER       NOT NULL CHECK (quantity > 0),
    unit_price  NUMERIC(10,2) NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_order_items_order ON order_items(order_id);

-- BOOKINGS TABLE
CREATE TABLE IF NOT EXISTS bookings (
    id          BIGSERIAL PRIMARY KEY,
    user_id     BIGINT        NOT NULL REFERENCES users(id),
    book_date   DATE          NOT NULL,
    book_time   VARCHAR(10)   NOT NULL,
    seats       INTEGER       NOT NULL CHECK (seats BETWEEN 1 AND 20),
    status      VARCHAR(20)   NOT NULL DEFAULT 'CONFIRMED' CHECK (status IN ('CONFIRMED','CANCELLED','COMPLETED')),
    created_at  TIMESTAMP     NOT NULL DEFAULT NOW(),
    updated_at  TIMESTAMP     NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_bookings_user ON bookings(user_id);
CREATE INDEX IF NOT EXISTS idx_bookings_date ON bookings(book_date);

-- REVIEWS TABLE
CREATE TABLE IF NOT EXISTS reviews (
    id          BIGSERIAL PRIMARY KEY,
    user_id     BIGINT        NOT NULL REFERENCES users(id),
    item_id     BIGINT        NOT NULL REFERENCES menu_items(id),
    rating      SMALLINT      NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment     VARCHAR(500),
    created_at  TIMESTAMP     NOT NULL DEFAULT NOW(),
    UNIQUE (user_id, item_id)
);
