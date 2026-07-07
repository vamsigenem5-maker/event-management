-- ============================================================
-- EventSphere – Seed Data
-- Idempotent: safe to run multiple times (ON CONFLICT DO NOTHING)
-- BCrypt hash used: password123 →
--   $2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy
-- ============================================================

-- ────────────────────────────────────────────────────────────
-- CATEGORIES (5)
-- ────────────────────────────────────────────────────────────
INSERT INTO categories (id, name, description, icon_url, active)
VALUES
    (1, 'Technology',
     'Tech conferences, hackathons, workshops, and developer meetups covering AI, Cloud, Web Development, and more.',
     'https://cdn-icons-png.flaticon.com/512/2920/2920277.png', TRUE),

    (2, 'Music & Entertainment',
     'Live concerts, music festivals, stand-up comedy nights, film screenings, and theatrical performances.',
     'https://cdn-icons-png.flaticon.com/512/3844/3844724.png', TRUE),

    (3, 'Business & Finance',
     'Networking events, startup summits, investor meets, leadership conferences, and entrepreneurship bootcamps.',
     'https://cdn-icons-png.flaticon.com/512/2920/2920286.png', TRUE),

    (4, 'Health & Wellness',
     'Yoga retreats, mental health seminars, fitness workshops, nutrition masterclasses, and wellness expos.',
     'https://cdn-icons-png.flaticon.com/512/3209/3209265.png', TRUE),

    (5, 'Arts & Culture',
     'Art exhibitions, cultural festivals, photography workshops, craft fairs, and heritage walks.',
     'https://cdn-icons-png.flaticon.com/512/3596/3596164.png', TRUE)
ON CONFLICT (name) DO NOTHING;

-- Reset sequence to avoid PK conflicts
SELECT setval('categories_id_seq', (SELECT MAX(id) FROM categories));

-- ────────────────────────────────────────────────────────────
-- USERS (5)
-- ────────────────────────────────────────────────────────────
-- Password for all: password123
-- BCrypt hash: $2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy

INSERT INTO users (id, first_name, last_name, email, password, phone, role, email_verified, active)
VALUES
    -- Admin
    (1, 'Super', 'Admin',
     'admin@eventsphere.com',
     '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
     '+91-9000000001', 'ADMIN', TRUE, TRUE),

    -- Organizer 1 - Technology focused
    (2, 'Tech', 'Events',
     'tech.events@eventsphere.com',
     '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
     '+91-9000000002', 'ORGANIZER', TRUE, TRUE),

    -- Organizer 2 - Cultural focused
    (3, 'Cultural', 'Events',
     'cultural.events@eventsphere.com',
     '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
     '+91-9000000003', 'ORGANIZER', TRUE, TRUE),

    -- Regular User 1
    (4, 'John', 'Doe',
     'john.doe@example.com',
     '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
     '+91-9876543210', 'USER', TRUE, TRUE),

    -- Regular User 2
    (5, 'Jane', 'Smith',
     'jane.smith@example.com',
     '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
     '+91-9876543211', 'USER', TRUE, TRUE)
ON CONFLICT (email) DO NOTHING;

SELECT setval('users_id_seq', (SELECT MAX(id) FROM users));

-- ────────────────────────────────────────────────────────────
-- EVENTS (5)
-- ────────────────────────────────────────────────────────────
INSERT INTO events (
    id, title, description, category_id, venue, city, address,
    event_date, event_time, duration_minutes, total_capacity,
    price, status, featured, organizer_id, tags, view_count
)
VALUES
    -- Event 1: APPROVED, featured, Technology
    (1,
     'TechSphere 2026 – India''s Premier Developer Conference',
     'Join 2,000+ developers, architects, and tech leaders for India''s most awaited developer conference. ' ||
     'Explore cutting-edge sessions on AI/ML, Cloud Native, DevSecOps, Web3, and Quantum Computing. ' ||
     'Featuring keynotes from Google, Microsoft, and leading Indian startups. ' ||
     'Includes 30+ workshops, 50+ speakers, and a 24-hour hackathon with prizes worth ₹10 Lakhs.',
     1, -- Technology
     'Bharat Mandapam Convention Centre',
     'New Delhi',
     'Bharat Mandapam, Pragati Maidan, Ring Road, New Delhi – 110001',
     '2026-09-15', '09:00:00', 480, 2000,
     1500.00, 'APPROVED', TRUE,
     2, -- organizer: tech.events
     'technology,ai,cloud,devops,hackathon,web3,conference',
     1250),

    -- Event 2: APPROVED, Technology – Paid
    (2,
     'AI & Machine Learning Summit – Bangalore 2026',
     'A deep-dive summit dedicated exclusively to Artificial Intelligence and Machine Learning practitioners. ' ||
     'Explore real-world case studies from healthcare, fintech, and e-commerce. ' ||
     'Sessions cover LLMs, Responsible AI, MLOps, Vector Databases, and Generative AI applications. ' ||
     'Networking dinner included. Certificates issued to all attendees.',
     1, -- Technology
     'The Leela Palace Bengaluru',
     'Bangalore',
     '23, Old Airport Road, HAL, Bangalore – 560008',
     '2026-08-20', '10:00:00', 360, 500,
     2500.00, 'APPROVED', TRUE,
     2, -- organizer: tech.events
     'ai,ml,machinelearning,llm,datascience,mlops',
     875),

    -- Event 3: PENDING – Business
    (3,
     'StartupIndia Growth Summit 2026',
     'The premier gathering for Indian entrepreneurs, investors, and ecosystem enablers. ' ||
     'Pitch your startup to 100+ VCs and Angel investors. Attend masterclasses on fundraising, ' ||
     'product-market fit, growth hacking, and international expansion. ' ||
     'Curated 1:1 mentoring sessions with unicorn founders.',
     3, -- Business & Finance
     'HICC – Hyderabad International Convention Centre',
     'Hyderabad',
     'Novotel & HICC Complex, Madhapur, Hyderabad – 500081',
     '2026-10-05', '09:30:00', 420, 800,
     3000.00, 'PENDING', FALSE,
     2, -- organizer: tech.events
     'startup,entrepreneurship,funding,vc,pitch,india',
     320),

    -- Event 4: DRAFT – Arts & Culture (free)
    (4,
     'Canvas & Culture – Mumbai Art Festival 2026',
     'A celebration of Indian contemporary art, folk traditions, and modern creative expression. ' ||
     'Features 80+ artists across painting, sculpture, digital art, and installation art. ' ||
     'Live mural painting, pottery workshops, and a curated photography exhibition. ' ||
     'Free entry — open to all art lovers.',
     5, -- Arts & Culture
     'National Centre for the Performing Arts (NCPA)',
     'Mumbai',
     'NCPA Marg, Nariman Point, Mumbai – 400021',
     '2026-11-20', '11:00:00', 300, 1000,
     0.00, 'DRAFT', FALSE,
     3, -- organizer: cultural.events
     'art,culture,festival,painting,mumbai,free',
     45),

    -- Event 5: COMPLETED – Health & Wellness
    (5,
     'MindBody Wellness Retreat – Rishikesh 2026',
     'A transformative 2-day wellness retreat nestled in the foothills of the Himalayas. ' ||
     'Experience sunrise yoga, guided meditation, Ayurvedic consultations, and forest therapy walks. ' ||
     'Led by internationally certified wellness coaches and yoga masters. ' ||
     'Limited to 100 participants for an intimate experience. All meals included.',
     4, -- Health & Wellness
     'Ananda in the Himalayas',
     'Rishikesh',
     'The Palace Estate, Narendra Nagar, Rishikesh, Uttarakhand – 249175',
     '2026-06-10', '06:00:00', 1440, 100,
     8500.00, 'COMPLETED', FALSE,
     3, -- organizer: cultural.events
     'wellness,yoga,meditation,retreat,rishikesh,ayurveda',
     2100)
ON CONFLICT DO NOTHING;

SELECT setval('events_id_seq', (SELECT MAX(id) FROM events));

-- ────────────────────────────────────────────────────────────
-- COUPONS (2)
-- ────────────────────────────────────────────────────────────
INSERT INTO coupons (
    id, code, discount_type, discount_value, max_uses, used_count,
    min_order_amount, max_discount, expires_at, active, event_id
)
VALUES
    -- WELCOME10: 10% off, applicable to orders above ₹500, max discount ₹500
    (1,
     'WELCOME10',
     'PERCENTAGE',
     10.00,
     100,
     0,
     500.00,
     500.00,
     '2026-12-31 23:59:59+05:30',
     TRUE,
     NULL -- global coupon
    ),

    -- SAVE100: flat ₹100 off, applicable to orders above ₹1000
    (2,
     'SAVE100',
     'FIXED',
     100.00,
     50,
     0,
     1000.00,
     100.00,
     '2026-12-31 23:59:59+05:30',
     TRUE,
     NULL -- global coupon
    )
ON CONFLICT (code) DO NOTHING;

SELECT setval('coupons_id_seq', (SELECT MAX(id) FROM coupons));

-- ────────────────────────────────────────────────────────────
-- SPEAKERS for TechSphere 2026 (Event 1)
-- ────────────────────────────────────────────────────────────
INSERT INTO speakers (id, event_id, name, bio, designation, company, display_order)
VALUES
    (1, 1, 'Dr. Priya Sharma',
     'AI Research Scientist with 15+ years in machine learning. Former Google Brain researcher and IIT Delhi alumna.',
     'Principal AI Scientist', 'Google India', 1),

    (2, 1, 'Rahul Mehta',
     'Cloud architect and DevOps evangelist. Author of "Cloud Native India". AWS Community Hero.',
     'Chief Architect', 'TCS Digital', 2),

    (3, 1, 'Ananya Krishnan',
     'Cybersecurity expert and ethical hacker. Speaker at DEF CON and Black Hat Asia.',
     'Head of Security', 'Razorpay', 3),

    (4, 2, 'Prof. Vikram Nair',
     'Professor of Computer Science at IISc Bangalore. Pioneer in federated learning research.',
     'Professor & AI Lead', 'IISc Bangalore', 1),

    (5, 2, 'Meera Patel',
     'MLOps practitioner helping enterprises deploy AI at scale. 10+ years in data engineering.',
     'VP of Engineering', 'Flipkart AI', 2)
ON CONFLICT DO NOTHING;

SELECT setval('speakers_id_seq', (SELECT MAX(id) FROM speakers));

-- ────────────────────────────────────────────────────────────
-- SCHEDULE for TechSphere 2026 (Event 1, 2026-09-15)
-- ────────────────────────────────────────────────────────────
INSERT INTO schedules (id, event_id, title, description, start_time, end_time, speaker_id, location, type)
VALUES
    (1, 1, 'Registration & Welcome Coffee', 'Attendee check-in and networking breakfast.',
     '2026-09-15 08:00:00+05:30', '2026-09-15 09:00:00+05:30', NULL, 'Main Lobby', 'BREAK'),

    (2, 1, 'Opening Keynote: The Future of Indian Tech',
     'A visionary keynote on India''s role in shaping global technology.',
     '2026-09-15 09:00:00+05:30', '2026-09-15 10:00:00+05:30', 1, 'Main Auditorium', 'KEYNOTE'),

    (3, 1, 'Cloud Native Architecture at Scale',
     'Real-world patterns for building resilient, scalable microservices on Kubernetes.',
     '2026-09-15 10:15:00+05:30', '2026-09-15 11:15:00+05:30', 2, 'Hall A', 'SESSION'),

    (4, 1, 'Securing Your Supply Chain',
     'Practical DevSecOps strategies to prevent supply chain attacks.',
     '2026-09-15 11:30:00+05:30', '2026-09-15 12:30:00+05:30', 3, 'Hall B', 'SESSION'),

    (5, 1, 'Networking Lunch',
     'Curated lunch with structured networking tables by tech domain.',
     '2026-09-15 12:30:00+05:30', '2026-09-15 13:30:00+05:30', NULL, 'Exhibition Hall', 'BREAK'),

    (6, 1, 'Workshop: Building LLM Apps with LangChain',
     'Hands-on workshop building a production-grade RAG application.',
     '2026-09-15 13:30:00+05:30', '2026-09-15 16:30:00+05:30', 1, 'Workshop Lab 1', 'WORKSHOP'),

    (7, 1, 'Closing Panel: Open Source in India',
     'Panel discussion with leading OSS contributors on India''s open source ecosystem.',
     '2026-09-15 16:45:00+05:30', '2026-09-15 17:45:00+05:30', NULL, 'Main Auditorium', 'PANEL')
ON CONFLICT DO NOTHING;

SELECT setval('schedules_id_seq', (SELECT MAX(id) FROM schedules));

-- ────────────────────────────────────────────────────────────
-- NOTIFICATIONS: Welcome notifications for seed users
-- ────────────────────────────────────────────────────────────
INSERT INTO notifications (user_id, title, message, type, is_read, action_url)
VALUES
    (4, 'Welcome to EventSphere! 🎉',
     'Hello John! Your account has been created successfully. Explore upcoming events and register today.',
     'INFO', FALSE, '/events'),

    (5, 'Welcome to EventSphere! 🎉',
     'Hello Jane! Your account has been created successfully. Discover events near you.',
     'INFO', FALSE, '/events'),

    (4, 'New Event: TechSphere 2026 is Live!',
     'TechSphere 2026 – India''s Premier Developer Conference is now open for registrations. Early bird tickets available!',
     'EVENT', FALSE, '/events/1'),

    (5, 'New Event: AI & ML Summit is Live!',
     'The AI & Machine Learning Summit Bangalore 2026 is accepting registrations. Reserve your spot now!',
     'EVENT', FALSE, '/events/2')
ON CONFLICT DO NOTHING;

-- ────────────────────────────────────────────────────────────
-- Verify seed data
-- ────────────────────────────────────────────────────────────
DO $$
BEGIN
    RAISE NOTICE 'Seed completed. Summary:';
    RAISE NOTICE '  Categories : %', (SELECT COUNT(*) FROM categories);
    RAISE NOTICE '  Users      : %', (SELECT COUNT(*) FROM users);
    RAISE NOTICE '  Events     : %', (SELECT COUNT(*) FROM events);
    RAISE NOTICE '  Coupons    : %', (SELECT COUNT(*) FROM coupons);
    RAISE NOTICE '  Speakers   : %', (SELECT COUNT(*) FROM speakers);
    RAISE NOTICE '  Schedules  : %', (SELECT COUNT(*) FROM schedules);
    RAISE NOTICE '  Notifications: %', (SELECT COUNT(*) FROM notifications);
END $$;
