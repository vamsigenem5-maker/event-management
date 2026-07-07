-- ============================================================
-- EventSphere – PostgreSQL Database Schema
-- DB Host: db.ounyhhrzhkkuuovluoxr.supabase.co
-- Run this script once to initialize all tables & indexes.
-- ============================================================

-- Enable required extensions
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- ────────────────────────────────────────────────────────────
-- TABLE: categories
-- ────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS categories (
    id          BIGSERIAL       PRIMARY KEY,
    name        VARCHAR(100)    NOT NULL UNIQUE,
    description TEXT,
    icon_url    TEXT,
    active      BOOLEAN         NOT NULL DEFAULT TRUE,
    created_at  TIMESTAMPTZ     NOT NULL DEFAULT NOW()
);

-- ────────────────────────────────────────────────────────────
-- TABLE: users
-- ────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS users (
    id                          BIGSERIAL       PRIMARY KEY,
    first_name                  VARCHAR(100),
    last_name                   VARCHAR(100),
    email                       VARCHAR(255)    NOT NULL UNIQUE,
    password                    VARCHAR(255)    NOT NULL,
    phone                       VARCHAR(20),
    role                        VARCHAR(20)     NOT NULL DEFAULT 'USER',
    email_verified              BOOLEAN         NOT NULL DEFAULT FALSE,
    avatar_url                  TEXT,
    email_verification_token    VARCHAR(255),
    password_reset_token        VARCHAR(255),
    password_reset_token_expiry TIMESTAMPTZ,
    active                      BOOLEAN         NOT NULL DEFAULT TRUE,
    created_at                  TIMESTAMPTZ     NOT NULL DEFAULT NOW(),
    updated_at                  TIMESTAMPTZ     NOT NULL DEFAULT NOW()
);

-- ────────────────────────────────────────────────────────────
-- TABLE: events
-- ────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS events (
    id               BIGSERIAL       PRIMARY KEY,
    title            VARCHAR(200)    NOT NULL,
    description      TEXT,
    category_id      BIGINT          REFERENCES categories(id) ON DELETE SET NULL,
    venue            VARCHAR(200),
    city             VARCHAR(100),
    address          TEXT,
    event_date       DATE,
    event_time       TIME,
    duration_minutes INT,
    total_capacity   INT,
    price            NUMERIC(12,2)   NOT NULL DEFAULT 0,
    banner_url       TEXT,
    status           VARCHAR(20)     NOT NULL DEFAULT 'PENDING',
    featured         BOOLEAN         NOT NULL DEFAULT FALSE,
    organizer_id     BIGINT          REFERENCES users(id) ON DELETE SET NULL,
    tags             TEXT,
    view_count       BIGINT          NOT NULL DEFAULT 0,
    created_at       TIMESTAMPTZ     NOT NULL DEFAULT NOW(),
    updated_at       TIMESTAMPTZ     NOT NULL DEFAULT NOW()
);

-- ────────────────────────────────────────────────────────────
-- TABLE: registrations
-- ────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS registrations (
    id              BIGSERIAL       PRIMARY KEY,
    user_id         BIGINT          NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    event_id        BIGINT          NOT NULL REFERENCES events(id) ON DELETE CASCADE,
    registered_at   TIMESTAMPTZ     NOT NULL DEFAULT NOW(),
    status          VARCHAR(20)     NOT NULL DEFAULT 'PENDING',
    total_amount    NUMERIC(12,2),
    coupon_code     VARCHAR(50),
    discount_amount NUMERIC(12,2)   NOT NULL DEFAULT 0
);

-- ────────────────────────────────────────────────────────────
-- TABLE: tickets
-- ────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS tickets (
    id                      BIGSERIAL       PRIMARY KEY,
    ticket_number           VARCHAR(20)     NOT NULL UNIQUE,
    qr_code_data            TEXT,
    qr_code_image_base64    TEXT,
    registration_id         BIGINT          NOT NULL UNIQUE REFERENCES registrations(id) ON DELETE CASCADE,
    status                  VARCHAR(20)     NOT NULL DEFAULT 'ACTIVE',
    download_count          INT             NOT NULL DEFAULT 0,
    issued_at               TIMESTAMPTZ     NOT NULL DEFAULT NOW()
);

-- ────────────────────────────────────────────────────────────
-- TABLE: payments
-- ────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS payments (
    id               BIGSERIAL       PRIMARY KEY,
    transaction_id   VARCHAR(100)    UNIQUE,
    amount           NUMERIC(12,2),
    currency         VARCHAR(10)     NOT NULL DEFAULT 'INR',
    status           VARCHAR(20)     NOT NULL DEFAULT 'PENDING',
    payment_date     TIMESTAMPTZ,
    gateway          VARCHAR(20)     NOT NULL DEFAULT 'MOCK',
    registration_id  BIGINT          NOT NULL UNIQUE REFERENCES registrations(id) ON DELETE CASCADE,
    gateway_response TEXT
);

-- ────────────────────────────────────────────────────────────
-- TABLE: feedback
-- ────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS feedback (
    id         BIGSERIAL   PRIMARY KEY,
    user_id    BIGINT      NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    event_id   BIGINT      NOT NULL REFERENCES events(id) ON DELETE CASCADE,
    rating     INT         CHECK (rating BETWEEN 1 AND 5),
    review     TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    approved   BOOLEAN     NOT NULL DEFAULT TRUE,
    UNIQUE (user_id, event_id)
);

-- ────────────────────────────────────────────────────────────
-- TABLE: notifications
-- ────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS notifications (
    id         BIGSERIAL       PRIMARY KEY,
    user_id    BIGINT          NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    title      VARCHAR(200),
    message    TEXT,
    type       VARCHAR(20)     NOT NULL DEFAULT 'INFO',
    is_read    BOOLEAN         NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ     NOT NULL DEFAULT NOW(),
    action_url TEXT
);

-- ────────────────────────────────────────────────────────────
-- TABLE: event_images
-- ────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS event_images (
    id          BIGSERIAL   PRIMARY KEY,
    event_id    BIGINT      NOT NULL REFERENCES events(id) ON DELETE CASCADE,
    image_url   TEXT,
    is_primary  BOOLEAN     NOT NULL DEFAULT FALSE,
    uploaded_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ────────────────────────────────────────────────────────────
-- TABLE: speakers
-- ────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS speakers (
    id            BIGSERIAL       PRIMARY KEY,
    event_id      BIGINT          NOT NULL REFERENCES events(id) ON DELETE CASCADE,
    name          VARCHAR(100)    NOT NULL,
    bio           TEXT,
    photo_url     TEXT,
    designation   VARCHAR(150),
    company       VARCHAR(150),
    linkedin_url  TEXT,
    display_order INT             NOT NULL DEFAULT 0
);

-- ────────────────────────────────────────────────────────────
-- TABLE: schedules
-- ────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS schedules (
    id          BIGSERIAL       PRIMARY KEY,
    event_id    BIGINT          NOT NULL REFERENCES events(id) ON DELETE CASCADE,
    title       VARCHAR(200)    NOT NULL,
    description TEXT,
    start_time  TIMESTAMPTZ,
    end_time    TIMESTAMPTZ,
    speaker_id  BIGINT          REFERENCES speakers(id) ON DELETE SET NULL,
    location    VARCHAR(200),
    type        VARCHAR(20)     NOT NULL DEFAULT 'SESSION'
);

-- ────────────────────────────────────────────────────────────
-- TABLE: attendance
-- ────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS attendance (
    id               BIGSERIAL       PRIMARY KEY,
    ticket_id        BIGINT          NOT NULL REFERENCES tickets(id) ON DELETE CASCADE,
    checked_in_at    TIMESTAMPTZ     NOT NULL DEFAULT NOW(),
    checked_in_by    VARCHAR(100),
    check_in_method  VARCHAR(20)     NOT NULL DEFAULT 'QR'
);

-- ────────────────────────────────────────────────────────────
-- TABLE: certificates
-- ────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS certificates (
    id                 BIGSERIAL       PRIMARY KEY,
    user_id            BIGINT          NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    event_id           BIGINT          NOT NULL REFERENCES events(id) ON DELETE CASCADE,
    certificate_number VARCHAR(50)     UNIQUE,
    issued_at          TIMESTAMPTZ     NOT NULL DEFAULT NOW(),
    certificate_url    TEXT,
    download_count     INT             NOT NULL DEFAULT 0
);

-- ────────────────────────────────────────────────────────────
-- TABLE: coupons
-- ────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS coupons (
    id                BIGSERIAL       PRIMARY KEY,
    code              VARCHAR(50)     NOT NULL UNIQUE,
    discount_type     VARCHAR(20),
    discount_value    NUMERIC(10,2),
    max_uses          INT,
    used_count        INT             NOT NULL DEFAULT 0,
    min_order_amount  NUMERIC(12,2)   NOT NULL DEFAULT 0,
    max_discount      NUMERIC(12,2),
    expires_at        TIMESTAMPTZ,
    active            BOOLEAN         NOT NULL DEFAULT TRUE,
    event_id          BIGINT          REFERENCES events(id) ON DELETE SET NULL
);

-- ============================================================
-- INDEXES – for performance
-- ============================================================
CREATE INDEX IF NOT EXISTS idx_events_status        ON events(status);
CREATE INDEX IF NOT EXISTS idx_events_event_date    ON events(event_date);
CREATE INDEX IF NOT EXISTS idx_events_organizer_id  ON events(organizer_id);
CREATE INDEX IF NOT EXISTS idx_events_category_id   ON events(category_id);
CREATE INDEX IF NOT EXISTS idx_events_featured       ON events(featured);

CREATE INDEX IF NOT EXISTS idx_registrations_user_id  ON registrations(user_id);
CREATE INDEX IF NOT EXISTS idx_registrations_event_id ON registrations(event_id);

CREATE INDEX IF NOT EXISTS idx_tickets_ticket_number ON tickets(ticket_number);
CREATE INDEX IF NOT EXISTS idx_tickets_status        ON tickets(status);

CREATE INDEX IF NOT EXISTS idx_notifications_user_read ON notifications(user_id, is_read);
CREATE INDEX IF NOT EXISTS idx_notifications_created   ON notifications(created_at DESC);

CREATE INDEX IF NOT EXISTS idx_feedback_event_id ON feedback(event_id);
CREATE INDEX IF NOT EXISTS idx_feedback_rating   ON feedback(rating);

CREATE INDEX IF NOT EXISTS idx_speakers_event_id  ON speakers(event_id);
CREATE INDEX IF NOT EXISTS idx_schedules_event_id ON schedules(event_id);
CREATE INDEX IF NOT EXISTS idx_attendance_ticket  ON attendance(ticket_id);
CREATE INDEX IF NOT EXISTS idx_certificates_user  ON certificates(user_id);
CREATE INDEX IF NOT EXISTS idx_certificates_event ON certificates(event_id);
CREATE INDEX IF NOT EXISTS idx_event_images_event ON event_images(event_id);
CREATE INDEX IF NOT EXISTS idx_coupons_code       ON coupons(code);
