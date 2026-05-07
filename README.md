# 🍽️ CanteenHub - Real-Time Food Ordering System

A full-stack web application for canteen food ordering with real-time order tracking, table booking, and admin management.

---

## Tech Stack

| Layer    | Technology                    |
|----------|-------------------------------|
| Frontend | React.js, React Router, Axios |
| Backend  | Spring Boot 3, Spring Security|
| Database | Oracle (PL/SQL)               |
| Auth     | JWT (HS256)                   |

---

## Project Structure

```
Canteen_Food_Ordering/
├── database/
│   ├── 01_schema.sql              # Tables, indexes, constraints
│   ├── 02_procedures_triggers.sql # Stored procedures & triggers
│   └── 03_sample_data.sql         # Seed data
├── backend/
│   ├── pom.xml
│   └── src/main/java/com/canteen/
│       ├── model/                 # JPA entities
│       ├── dto/                   # Request/Response DTOs
│       ├── repository/            # Spring Data JPA repos
│       ├── service/               # Business logic
│       ├── controller/            # REST controllers
│       ├── security/              # JWT filter & util
│       ├── config/                # Security & CORS config
│       └── exception/             # Global exception handler
└── frontend/
    └── src/
        ├── api/axios.js           # Axios instance with interceptors
        ├── context/               # Auth, Cart, Theme contexts
        ├── components/            # Navbar, Footer, MenuCard
        └── pages/                 # All page components
```

---

## API Endpoints

### Auth
| Method | Endpoint            | Description     |
|--------|---------------------|-----------------|
| POST   | /api/auth/register  | Register user   |
| POST   | /api/auth/login     | Login           |

### Menu
| Method | Endpoint        | Auth     | Description          |
|--------|-----------------|----------|----------------------|
| GET    | /api/menu       | Public   | Get all items        |
| GET    | /api/menu/{id}  | Public   | Get item by ID       |
| POST   | /api/menu       | Admin    | Create item          |
| PUT    | /api/menu/{id}  | Admin    | Update item          |
| DELETE | /api/menu/{id}  | Admin    | Delete item          |

### Orders
| Method | Endpoint          | Auth  | Description       |
|--------|-------------------|-------|-------------------|
| POST   | /api/orders       | User  | Place order       |
| GET    | /api/orders       | User  | My orders         |
| GET    | /api/orders/{id}  | User  | Order detail      |

### Bookings
| Method | Endpoint                    | Auth  | Description          |
|--------|-----------------------------|-------|----------------------|
| GET    | /api/bookings/availability  | User  | Check available seats|
| POST   | /api/bookings               | User  | Book table           |
| GET    | /api/bookings               | User  | My bookings          |
| PUT    | /api/bookings/{id}/cancel   | User  | Cancel booking       |

### Admin
| Method | Endpoint                        | Auth  | Description          |
|--------|---------------------------------|-------|----------------------|
| GET    | /api/admin/orders               | Admin | All orders           |
| PUT    | /api/admin/orders/{id}/status   | Admin | Update order status  |
| GET    | /api/admin/bookings             | Admin | All bookings         |
| GET    | /api/admin/analytics            | Admin | Dashboard analytics  |

---

## Setup Instructions

### 1. Database Setup
```sql
-- Run scripts in order in Oracle SQL Developer or SQLPlus
@database/01_schema.sql
@database/02_procedures_triggers.sql
@database/03_sample_data.sql
```

### 2. Backend Setup
```bash
cd backend

# Update application.properties with your Oracle DB credentials:
# spring.datasource.url=jdbc:oracle:thin:@localhost:1521:XE
# spring.datasource.username=your_user
# spring.datasource.password=your_password

mvn spring-boot:run
# Runs on http://localhost:8080
```

### 3. Frontend Setup
```bash
cd frontend
npm install
npm start
# Runs on http://localhost:3000
```

---

## Default Credentials (from sample data)

| Role  | Email              | Password  |
|-------|--------------------|-----------|
| Admin | admin@canteen.com  | Admin@123 |
| User  | john@example.com   | User@123  |

---

## Features

- ✅ JWT Authentication (login/register)
- ✅ Role-based access (User/Admin)
- ✅ Menu browsing with search & category filter
- ✅ Persistent cart (localStorage)
- ✅ Order placement & real-time status tracking (polling)
- ✅ Table booking with seat availability check
- ✅ Admin dashboard with analytics
- ✅ Admin: manage menu, orders, bookings
- ✅ Email notifications (order & booking confirmation)
- ✅ Dark mode toggle
- ✅ Responsive design (mobile + desktop)
- ✅ Toast notifications
- ✅ Loading spinners & smooth animations
