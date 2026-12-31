# HIREQURIO

A responsive, installable recruitment marketplace prototype for job seekers and recruiters. Includes account registration/login, role-based workspaces, job publishing and discovery, applications, resume upload and local rule-based analysis, bulk resume screening, candidate status updates, notifications, analytics and PWA shell caching.

## Quick start (Windows 11)

1. Install Python 3.11 or newer from https://www.python.org/downloads/.
2. Extract this folder to a writable location, for example `C:\Users\YOUR_NAME\Documents\HIREQURIO`.
3. Double-click `run_windows.bat`.
4. Open http://127.0.0.1:8000 in Chrome or Edge.

The first launch creates `.venv`, installs dependencies and initializes `hirequrio.db`. Internet is needed for the initial package installation. Google Fonts are optional; the UI has system fallbacks.

## Demo recruiter account

- Email: `demo.recruiter@hirequrio.local`
- Password: `Demo@12345`

Use **Get started** to create a separate candidate or recruiter account. For local demonstration, email verification is not configured.

## Main capabilities

- Public landing page and job discovery.
- Candidate and recruiter registration with separate role-based workspaces.
- Recruiter company profile plus job create, edit and remove controls. Existing applications are preserved when a job is removed from public listings.
- Candidate resume library for PDF, DOCX and TXT files (max 8 MB), with local analysis and optional explicit Gemini review.
- Local skill extraction and explainable resume completeness score.
- Job matching based on overlap between extracted candidate skills and listed job skills.
- Job-specific applications: candidates select an existing resume or upload a new resume on the job application page. Each application retains the exact resume selected for that job; recruiters can review/download that submitted file.
- Recruiter bulk screening of up to 20 files per request.
- Recruiter-controlled application statuses, candidate withdrawal, and recruiter deletion of rejected applications.
- Interview scheduling with date, start/end time, Online meeting link or Offline venue, notes, and candidate notifications.
- In-app notifications for application and interview events.
- Responsive UI and installable PWA shell.
- SQLite persistence for local prototype data.

## API documentation

After starting the server, open http://127.0.0.1:8000/docs.

## Important prototype limitations

This is a complete runnable local prototype, not a production-certified hiring service. The resume analyzer is deterministic, dictionary/rule-based NLP; it does not use a paid LLM or make validated hiring predictions. Matching scores are explainable skill-overlap heuristics, not probability of job success. Bulk-screened files are processed per request and are not persisted as candidate profiles. Email verification, full admin moderation, managed PostgreSQL/Supabase, company multi-member tenancy, formal audit trails, antivirus scanning, background queues and production deployment are not yet implemented. Interview notifications are in-app; optional SMTP delivery requires configuration. The app uses local SQLite and local file storage; do not expose it to the public internet or use real sensitive resumes before production hardening.

## Production hardening required before public launch

- Replace local SQLite with managed PostgreSQL and apply migrations.
- Integrate managed authentication (e.g. Supabase Auth) and secure role/tenant policies.
- Use private object storage, short-lived signed URLs, malware scanning and retention/deletion controls.
- Use a modern per-user salted password hashing scheme if local auth remains (Argon2id/bcrypt); rotate all secrets.
- Add CSRF/session protections appropriate to deployment, rate limiting, security headers, input/output validation and audit logging.
- Add durable background jobs, retries and idempotency for document processing and email delivery.
- Implement email verification, password reset, email provider integration and bounce handling.
- Add automated tests, backup/restore validation, monitoring, accessibility review and load/security testing.
- Conduct privacy/legal review for the jurisdictions where the service will operate.

## Project layout

```text
HIREQURIO/
  backend/main.py        FastAPI API and local SQLite persistence
  frontend/index.html    Application shell
  frontend/styles.css    Responsive cinematic glass UI
  frontend/app.js        Frontend workflows
  frontend/manifest.webmanifest
  frontend/sw.js
  storage/resumes/       Local uploaded resume files
  requirements.txt
  run_windows.bat
  README.md
```

## Data and privacy

The database and uploaded resumes are stored locally in the project directory. Delete `hirequrio.db` and the contents of `storage/resumes/` to reset local demo data (this permanently deletes local prototype records and files). Do not commit these files to GitHub.


## Enhanced intelligence and optional integrations

- Local resume intelligence detects skills, common resume sections, contact details and readable word count. It runs without an external API.
- Job matching explains required-skill overlap and missing skills. Recruiter ranking is advisory only; hiring decisions remain human-led.
- Optional Google Gemini resume review is triggered only when a candidate clicks **AI review**. That action sends the selected resume text to Google Gemini. Do not use it for confidential documents unless the candidate has permission to share them.
- Optional SMTP email notifications work when SMTP settings are configured. In-app notifications continue to work without SMTP.

### Configure Gemini later

1. Copy `.env.example` to `.env` in the project root.
2. Set `GEMINI_API_KEY` to your own Google AI Studio API key. Keep `.env` private; it is ignored by Git.
3. Optionally set `GEMINI_MODEL` to a model available to your API key.
4. Restart HIREQURIO. Local features continue to work if no key is configured.

The project remains a local development application using SQLite and local file storage. It is not yet production-hardened or a substitute for a managed cloud deployment, security review, backups, malware scanning, privacy/legal review and load testing.
