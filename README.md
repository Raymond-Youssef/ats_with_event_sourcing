# ATS System with Event Sourcing

This is a simple ATS (Applicant Tracking System) built using event sourcing principles. The system allows for the management of job applications, candidates, and their statuses.

## Endpoints
### Candidates
- `GET /api/v1/applications`: Lists all applications of active jobs.

### Jobs
- `GET /api/v1/jobs`: Lists all jobs, including deactivated ones.