# WorkBee

WorkBee is a full-stack gig marketplace that connects students with local businesses. Students can discover gigs, submit applications, complete projects, and build a career passport. Businesses can publish opportunities, review applications, approve work, and rate students.

## Features

### Student experience
- Student registration and login
- Profile management with skills, education, and portfolio details
- Gig discovery and detailed gig views
- Gig applications and withdrawal
- Project submissions and status updates
- Career passport with completed work and reviews

### Business experience
- Business registration and login
- Business profile management
- Gig creation and management
- Applicant review and application status updates
- Submitted-work review
- Student project ratings

## Technology stack

- **Frontend:** Flutter and Dart
- **Backend:** Django 6 and Django REST Framework
- **Authentication:** Django REST Framework token authentication
- **Database:** SQLite for local development, PostgreSQL through `DATABASE_URL` for deployed environments
- **Static files:** WhiteNoise
- **Deployment:** Gunicorn-compatible Django backend

## Repository structure

```text
workbee-app/
├── workbee_backend/       # Django REST API
│   ├── core/              # Project settings and root routes
│   ├── users/             # Authentication and user profiles
│   ├── students/          # Student-facing API views
│   ├── businesses/        # Business-facing API views
│   └── marketplace/       # Gigs, applications, projects, and reviews
└── workbee_frontend/      # Flutter application
    ├── lib/clients/       # API clients
    ├── lib/constants/     # API and app constants
    ├── lib/models/        # Client-side models
    ├── lib/pages/         # Authentication, student, and business screens
    └── lib/widgets/       # Shared UI components
```

## Prerequisites

- Python 3.12 or newer
- Flutter SDK compatible with Dart 3.13.3
- PostgreSQL for production or an externally hosted database

## Backend setup

```bash
cd workbee_backend
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
cp .env.example .env
python manage.py migrate
python manage.py runserver
```

The API will normally be available at `http://127.0.0.1:8000/`.

For a local environment without `DATABASE_URL`, Django automatically uses `workbee_backend/db.sqlite3`. Set `DATABASE_URL` to use PostgreSQL.

### Backend environment variables

| Variable | Purpose |
| --- | --- |
| `SECRET_KEY` | Django secret key used for cryptographic operations |
| `DEBUG` | Enables Django debug mode when set to `True` |
| `DATABASE_URL` | PostgreSQL connection string |
| `ALLOWED_HOSTS` | Comma-separated hostnames allowed by Django |

## Frontend setup

```bash
cd workbee_frontend
flutter pub get
flutter run
```

The Flutter app uses `https://workbee-app.onrender.com` as its default API base URL. Override it at launch time:

```bash
flutter run --dart-define=API_BASE_URL=http://127.0.0.1:8000
```

For Android emulators, a local Django server is commonly reachable through `http://10.0.2.2:8000` rather than `127.0.0.1`.

## API overview

The backend exposes the following route groups:

| Route group | Purpose |
| --- | --- |
| `/api/users/` | Registration, login, password recovery, and profiles |
| `/api/student/` | Student dashboards, gigs, applications, work, and career passport |
| `/api/business/` | Business dashboards, gigs, applications, projects, and ratings |
| `/api/health/` | Service health check |
| `/admin/` | Django administration |

## Running tests

Run backend tests:

```bash
cd workbee_backend
python manage.py test
```

Run Flutter tests:

```bash
cd workbee_frontend
flutter test
```

## Development notes

- Authentication uses token-based authentication.
- The Django database defaults to SQLite when `DATABASE_URL` is not set.
- CORS is currently configured to allow all origins.
- The frontend stores authentication and application state locally using `shared_preferences`.

## Contributing

1. Create a feature branch from `main`.
2. Make and test your changes.
3. Open a pull request with a clear summary and testing notes.
