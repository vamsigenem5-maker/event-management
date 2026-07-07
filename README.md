# ⚡ EventSphere – Smart Event Management System

![Java](https://img.shields.io/badge/Java-21-orange?style=flat-square&logo=openjdk)
![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.2.3-6DB33F?style=flat-square&logo=springboot)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-Supabase-3ECF8E?style=flat-square&logo=supabase)
![Docker](https://img.shields.io/badge/Docker-Ready-2496ED?style=flat-square&logo=docker)
![License](https://img.shields.io/badge/License-MIT-yellow?style=flat-square)
![CI/CD](https://img.shields.io/badge/CI%2FCD-GitHub%20Actions-2088FF?style=flat-square&logo=githubactions)

> A production-quality, full-stack **Smart Event Management System** with role-based access control, JWT authentication, QR ticketing, mock payment processing, analytics dashboards, and a premium GSAP-powered UI.

---

## ✨ Features

| Feature | Description |
|---------|-------------|
| 🔐 Multi-Role RBAC | Admin, Organizer, and User roles with fine-grained permissions |
| 📅 Event Lifecycle | Full CRUD with Draft → Pending → Approved → Completed workflow |
| 🎟️ QR Ticketing | ZXing-based QR code generation with PDF download |
| 💳 Payments | Mock payment gateway (Razorpay/Stripe-ready integration) |
| 🔔 Notifications | Real-time in-app notification system |
| 📊 Analytics | Admin & Organizer dashboards powered by Chart.js |
| 🎨 Premium UI | GSAP animations, glassmorphism, dark mode |
| 🗄️ Supabase | Hosted PostgreSQL on Supabase with connection pooling |
| 📄 Swagger Docs | Full OpenAPI 3 documentation at `/swagger-ui.html` |
| 🐳 Docker Ready | Multi-stage Dockerfile + Docker Compose for one-command deploy |
| 🧾 Certificates | PDF certificate generation via iText after event completion |
| 🏷️ Coupons | Percentage & fixed-amount discount coupon system |

---

## 🏗️ Architecture

```
┌──────────────────────────────────────────────────────────────┐
│                     CLIENT BROWSER                           │
│            HTML + Vanilla JS + GSAP + Chart.js               │
└─────────────────────────┬────────────────────────────────────┘
                          │ HTTP / REST API
                          ▼
┌──────────────────────────────────────────────────────────────┐
│               SPRING BOOT APPLICATION (Port 8080)            │
│  ┌─────────────┐  ┌──────────────┐  ┌────────────────────┐  │
│  │  REST API   │  │   Security   │  │  Business Services │  │
│  │ Controllers │  │ JWT + Spring │  │ Event/Auth/Ticket  │  │
│  └─────────────┘  └──────────────┘  └────────────────────┘  │
│  ┌──────────────────────────────────────────────────────┐    │
│  │          Spring Data JPA (Hibernate ORM)             │    │
│  └──────────────────────────────────────────────────────┘    │
└─────────────────────────┬────────────────────────────────────┘
                          │ JDBC / PostgreSQL Protocol
                          ▼
┌──────────────────────────────────────────────────────────────┐
│               SUPABASE PostgreSQL                            │
│         db.ounyhhrzhkkuuovluoxr.supabase.co:5432            │
│  ┌──────────────────────────────────────────────────────┐    │
│  │  users │ events │ registrations │ tickets │ payments │    │
│  │  feedback │ notifications │ certificates │ coupons  │    │
│  └──────────────────────────────────────────────────────┘    │
└──────────────────────────────────────────────────────────────┘
```

---

## 🚀 Quick Start

### Prerequisites

- ☕ **Java 21** – [Download Temurin](https://adoptium.net/)
- 🔧 **Maven 3.9+** – [Download Maven](https://maven.apache.org/download.cgi)
- 🗄️ **Supabase account** – Project `ounyhhrzhkkuuovluoxr` already configured

### 1. Clone the Repository

```bash
git clone https://github.com/vamsigenem5-maker/event-management.git
cd event-management
```

### 2. Configure Environment

```bash
cp .env.example .env
```

Open `.env` and set at minimum:

```properties
SUPABASE_DB_PASSWORD=your-actual-supabase-db-password
JWT_SECRET=your-random-256-bit-secret-key-here
```

### 3. Initialize Database

Run the SQL scripts on your Supabase project (via Supabase SQL Editor or psql):

```bash
# Using psql
psql "postgresql://postgres:YOUR_PASSWORD@db.ounyhhrzhkkuuovluoxr.supabase.co:5432/postgres" \
  -f src/main/resources/db/schema.sql \
  -f src/main/resources/db/data.sql
```

### 4. Run the Application

```bash
mvn spring-boot:run
```

### 5. Access the App

| URL | Description |
|-----|-------------|
| `http://localhost:8080` | Main application |
| `http://localhost:8080/swagger-ui.html` | Swagger API docs |
| `http://localhost:8080/actuator/health` | Health check |

---

## 🔑 Default Credentials

> **All users share the password: `password123`**

| Role | Email | Password | Description |
|------|-------|----------|-------------|
| 👑 Admin | `admin@eventsphere.com` | `password123` | Full system access |
| 🎪 Organizer | `tech.events@eventsphere.com` | `password123` | Manages tech events |
| 🎭 Organizer | `cultural.events@eventsphere.com` | `password123` | Manages cultural events |
| 👤 User | `john.doe@example.com` | `password123` | Regular attendee |
| 👤 User | `jane.smith@example.com` | `password123` | Regular attendee |

> ⚠️ Change all passwords immediately in a production environment!

---

## 🐳 Docker Deployment

### One-Command Start

```bash
# 1. Copy and configure environment
cp .env.example .env
# Edit .env with your actual secrets

# 2. Build and start
docker-compose up -d

# 3. View logs
docker-compose logs -f app

# 4. Stop
docker-compose down
```

### Build Image Only

```bash
docker build -t eventsphere:latest .
```

---

## 📚 API Documentation

Swagger UI is available at **`http://localhost:8080/swagger-ui.html`** after starting the application.

### Core Endpoints

#### 🔐 Authentication
| Method | Endpoint | Description |
|--------|----------|-------------|
| `POST` | `/api/auth/register` | Register new user |
| `POST` | `/api/auth/login` | Login, returns JWT token |
| `POST` | `/api/auth/refresh` | Refresh access token |
| `POST` | `/api/auth/forgot-password` | Request password reset |

#### 📅 Events
| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET` | `/api/events` | Browse all approved events (paginated) |
| `GET` | `/api/events/{id}` | Get event details |
| `POST` | `/api/events` | Create event (ORGANIZER+) |
| `PUT` | `/api/events/{id}` | Update event |
| `DELETE` | `/api/events/{id}` | Delete event |
| `PATCH` | `/api/events/{id}/status` | Approve/Reject (ADMIN) |

#### 🎟️ Registrations & Tickets
| Method | Endpoint | Description |
|--------|----------|-------------|
| `POST` | `/api/registrations` | Register for an event |
| `GET` | `/api/registrations/my` | My registrations |
| `GET` | `/api/tickets/my` | My tickets |
| `GET` | `/api/tickets/{id}/download` | Download PDF ticket |
| `POST` | `/api/tickets/{id}/check-in` | QR check-in (ORGANIZER) |

#### 📊 Admin
| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET` | `/api/admin/dashboard` | System analytics |
| `GET` | `/api/admin/users` | Manage users |
| `GET` | `/api/admin/events` | All events management |

---

## 🔒 Environment Variables

| Variable | Description | Required |
|----------|-------------|----------|
| `SUPABASE_DB_PASSWORD` | Supabase PostgreSQL password | ✅ Yes |
| `JWT_SECRET` | JWT signing secret (min 32 chars) | ✅ Yes |
| `MAIL_USERNAME` | SMTP email address | ⚪ Optional |
| `MAIL_PASSWORD` | SMTP password / Gmail App Password | ⚪ Optional |
| `UPLOAD_DIR` | Directory for file uploads | ⚪ Optional (default: `./uploads`) |
| `SUPABASE_URL` | Supabase project URL | ⚪ Optional |
| `SUPABASE_ANON_KEY` | Supabase anonymous key | ⚪ Optional |
| `SPRING_PROFILES_ACTIVE` | Spring profile (`dev`/`prod`) | ⚪ Optional (default: `dev`) |

---

## 📁 Project Structure

```
e:\event booking\
├── .github/
│   └── workflows/
│       └── ci.yml                    # GitHub Actions CI/CD pipeline
├── src/
│   └── main/
│       ├── java/
│       │   └── com/eventsphere/
│       │       ├── EventSphereApplication.java
│       │       ├── config/
│       │       │   ├── SecurityConfig.java
│       │       │   ├── SwaggerConfig.java
│       │       │   └── WebMvcConfig.java
│       │       ├── controller/
│       │       │   ├── AuthController.java
│       │       │   ├── EventController.java
│       │       │   ├── RegistrationController.java
│       │       │   ├── TicketController.java
│       │       │   ├── AdminController.java
│       │       │   └── NotificationController.java
│       │       ├── service/
│       │       │   ├── AuthService.java
│       │       │   ├── EventService.java
│       │       │   ├── RegistrationService.java
│       │       │   ├── TicketService.java
│       │       │   ├── PaymentService.java
│       │       │   ├── EmailService.java
│       │       │   └── QRCodeService.java
│       │       ├── repository/
│       │       │   ├── UserRepository.java
│       │       │   ├── EventRepository.java
│       │       │   ├── RegistrationRepository.java
│       │       │   └── TicketRepository.java
│       │       ├── model/
│       │       │   ├── User.java
│       │       │   ├── Event.java
│       │       │   ├── Registration.java
│       │       │   ├── Ticket.java
│       │       │   ├── Payment.java
│       │       │   ├── Category.java
│       │       │   └── Notification.java
│       │       ├── dto/
│       │       │   ├── request/
│       │       │   └── response/
│       │       ├── security/
│       │       │   ├── JwtUtil.java
│       │       │   └── UserDetailsServiceImpl.java
│       │       └── exception/
│       │           └── GlobalExceptionHandler.java
│       └── resources/
│           ├── application.yml
│           ├── application-dev.yml
│           ├── application-prod.yml
│           ├── db/
│           │   ├── schema.sql          # Database DDL
│           │   └── data.sql            # Seed data
│           └── static/
│               ├── index.html
│               ├── css/
│               └── js/
├── .env.example                        # Environment variables template
├── .gitignore
├── Dockerfile                          # Multi-stage Docker build
├── docker-compose.yml                  # Docker Compose configuration
├── pom.xml                             # Maven dependencies
└── README.md
```

---

## 🗄️ Database Schema

EventSphere uses **15 PostgreSQL tables** hosted on Supabase:

```
categories ──────────┐
                      │
users ────────────────┼──── events ──────────┬── event_images
                      │         │             ├── speakers ─── schedules
                      │         │             └── coupons
                      │         │
                      └── registrations ──── tickets ──── attendance
                               │
                               ├── payments
                               └── (user) ──── feedback
                                              notifications
                                              certificates
```

---

## 🛠️ Built With

### Backend
- **Spring Boot 3.2.3** – Application framework
- **Spring Security 6** – Authentication & authorization
- **Spring Data JPA** – ORM with Hibernate
- **PostgreSQL** – Database (hosted on Supabase)
- **JJWT 0.12** – JSON Web Token handling
- **ZXing** – QR code generation
- **iText 7** – PDF generation (tickets & certificates)
- **JavaMailSender** – Email notifications

### Frontend
- **HTML5 & Vanilla CSS** – Structure and styling
- **GSAP 3** – Premium animations
- **Chart.js** – Analytics dashboards
- **Axios** – HTTP client

### DevOps
- **Docker** – Containerization
- **GitHub Actions** – CI/CD pipeline
- **Supabase** – Managed PostgreSQL

### Documentation
- **SpringDoc OpenAPI 2** – Swagger UI

---

## 🧪 Running Tests

```bash
# Run all tests
mvn clean test

# Run with coverage report
mvn clean verify

# Run specific test class
mvn test -Dtest=EventServiceTest
```

---

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch: `git checkout -b feature/amazing-feature`
3. Commit your changes: `git commit -m 'feat: add amazing feature'`
4. Push to the branch: `git push origin feature/amazing-feature`
5. Open a Pull Request against `main`

Please follow [Conventional Commits](https://www.conventionalcommits.org/) for commit messages.

---

## 📄 License

This project is licensed under the **MIT License** – see the [LICENSE](LICENSE) file for details.

```
MIT License
Copyright (c) 2026 vamsigenem5-maker
Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction...
```

---

## 👤 Author

**vamsigenem5-maker**

- GitHub: [@vamsigenem5-maker](https://github.com/vamsigenem5-maker)
- Project: [event-management](https://github.com/vamsigenem5-maker/event-management)

---

## 🙏 Acknowledgments

- [Supabase](https://supabase.com) – For the amazing managed PostgreSQL platform
- [Spring Boot](https://spring.io/projects/spring-boot) – For the powerful Java framework
- [ZXing](https://github.com/zxing/zxing) – For QR code generation
- [GSAP](https://gsap.com) – For premium UI animations

---

<div align="center">
  <strong>⚡ Built with passion for the Indian developer community ⚡</strong>
</div>
