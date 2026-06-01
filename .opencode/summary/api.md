# API Summary — University LMS

## Total Endpoints: 67

| Module              | Count | Key Endpoints                                                 |
| ------------------- | ----- | ------------------------------------------------------------- |
| Auth                | 4     | login, refresh, forgot-password, reset-password               |
| User/Profile        | 2     | GET/PUT /auth/me                                              |
| Notifications       | 3     | list, mark-read, clear                                        |
| Courses             | 9     | CRUD, enroll, remove, manual enroll                           |
| Lessons & Materials | 9     | CRUD, reorder, complete, upload, delete                       |
| Assignments         | 5     | CRUD, list by course                                          |
| Submissions         | 5     | list (instructor), my-submission, submit, detail, grade       |
| Quizzes             | 3     | get questions, submit, result                                 |
| Gradebook           | 4     | student view, instructor view, override grade, release grades |
| Transcript          | 2     | student transcript, admin view                                |
| Activity Tracking   | 5     | heatmap, streak, log event, student list, per-student detail  |
| Admin Dashboard     | 3     | platform metrics, recent activity, alerts                     |
| Admin Users         | 5     | list, create, update, delete, resend activation               |
| Admin Audit Logs    | 1     | paginated filterable logs                                     |
| Admin Analytics     | 2     | generate report, export PDF                                   |
| Admin Config        | 2     | GET/PUT config                                                |
| Lookups             | 2     | departments, semesters                                        |
| File Upload         | 1     | generic file upload                                           |

## Auth

- JWT access token (15min) + refresh token (7 days)
- Role-based middleware on all protected endpoints

## Response Format

- Success: `{ success: true, data: { ... } }`
- Error: `{ success: false, error: { code, message, details? } }`
