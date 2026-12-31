# HIREQURIO - Final Source Audit Notes

## Fixes applied in this audit build
- Added the missing `urllib.request` and `urllib.error` imports required by the Gemini integration.
- Set the default Gemini model to `gemini-3.5-flash-lite`; an explicit `GEMINI_MODEL` in `.env` still takes precedence.
- Added bounded retries for transient Gemini network disconnects and temporary server/quota responses, with a clear 502 response after failure.
- Added validation for the required Gemini JSON response fields and types.
- Added a client-side in-flight guard to prevent repeated AI-review requests for the same resume.
- Fixed malformed HTML in the resume analysis result markup.
- Bumped the service-worker cache version so updated frontend assets are fetched.

## Checks run
- Python backend syntax compilation: passed.
- JavaScript syntax check with Node: passed.
- API smoke tests: health, candidate registration/session, job list, resume upload/list, recommendations, apply, candidate role restriction, recruiter registration and recruiter applications: passed.
- Gemini retry test with a simulated `RemoteDisconnected`: passed (retried and parsed a valid JSON response).

## Important limitations - not production ready
This is still a local SQLite + local-file-storage prototype. Before public deployment, implement and independently test HTTPS, session expiry/revocation policy, login and API rate limiting, secure cookie-based sessions or equivalent XSS-resistant token handling, CSRF protections where applicable, security headers, file type/content validation and malware scanning, data retention/deletion and backup/restore, audit logging, production database/storage access policies, monitoring, and privacy/legal review. The current app does not provide a complete admin/moderation console, email verification, password reset, or managed cloud deployment.

Gemini review sends the selected resume text to Google only when the candidate explicitly requests a review. Do not upload confidential or third-party resumes without permission. AI outputs and skill-overlap scores are advisory and must not make hiring decisions.

## HIREQURIO workflow upgrade (December 2026)
- Recruiters can edit their own job posts and remove them from public listings. Job removal is a soft delete so existing application history is retained.
- Candidates choose an existing resume or upload a job-specific resume directly on the job application page. Each application stores the selected resume reference and filename snapshot.
- Recruiter candidate views and skill matching now use the exact resume submitted for that application, not whichever resume the candidate uploaded most recently.
- Recruiters can download the resume attached to an application, schedule or reschedule interviews, and provide date, start/end time (IST), online meeting link or offline venue, and notes.
- Candidates see interview details in My Applications and receive in-app notifications. Optional SMTP can deliver email notifications when configured.
- Candidates can withdraw eligible applications. Recruiters can delete only rejected applications.
- Database startup performs safe additive migrations for the new interview and resume snapshot fields.

## Additional checks run
- Python backend syntax compilation: passed.
- JavaScript syntax check with Node: passed.
- Fresh SQLite/TestClient end-to-end tests: job create/update/soft-delete, per-application resume selection, recruiter resume review/download, interview scheduling and candidate visibility, rejected-application deletion: passed.
- Additional checks: offline interview venue, candidate withdrawal, resume ownership validation and recruiter access control: passed.
