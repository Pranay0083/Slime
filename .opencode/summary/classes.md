# Class Design Summary — University LMS

## Architecture Layers

- **Models (23)** — Mongoose schemas mapped to MongoDB collections
- **Services (20)** — Business logic modules handling API operations
- **DTOs (15+)** — Response shapes for API endpoints
- **Middlewares (5)** — Auth, validation, error handling, rate limiting, file upload

## Module Breakdown

| Module        | Models                                               | Services                                                        |
| ------------- | ---------------------------------------------------- | --------------------------------------------------------------- |
| Auth          | User, RefreshToken, PasswordResetToken               | AuthService                                                     |
| Users         | —                                                    | UserService, EmailService, FileUploadService                    |
| Courses       | Course, Enrollment                                   | CourseService, EnrollmentService                                |
| Content       | Lesson, Material, LessonProgress                     | LessonService, MaterialService, LessonProgressService           |
| Assessments   | Assignment, Question, Submission, Grade              | AssignmentService, QuizService, SubmissionService, GradeService |
| Gradebook     | GradeCategory, OverallGrade, Transcript              | GradebookService, TranscriptService                             |
| Activity      | ActivityEvent, DailySummary, Streak                  | ActivityService                                                 |
| Notifications | Notification                                         | NotificationService                                             |
| Admin         | AuditLog, SystemConfig, ReportTemplate, ReportExport | AuditService, ConfigService, AnalyticsService                   |
| **Total**     | **23 models**                                        | **20 services**                                                 |

## Key Dependencies

- AuthService → UserService, EmailService
- EnrollmentService → CourseService, UserService
- LessonService → LessonProgressService, MaterialService
- QuizService → SubmissionService, GradeService
- GradebookService → GradeService, GradeCategoryService
- TranscriptService → GradebookService
- AnalyticsService → GradebookService, CourseService, FileUploadService
- NotificationService → AuditService

## Design Patterns

- **Service Layer Pattern** — Controllers call services, services contain business logic
- **Repository Pattern** — Mongoose models handle DB access within services
- **DTO Pattern** — API responses are shaped DTOs, not raw models
- **Middleware Chain** — Auth → Validation → Controller → Service → Response
