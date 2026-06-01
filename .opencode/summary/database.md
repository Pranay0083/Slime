# Database Schema Summary — University LMS

## Platform: MongoDB

## Collections: 23

| #   | Collection          | Purpose                                | Key Indexes                                 |
| --- | ------------------- | -------------------------------------- | ------------------------------------------- |
| 1   | users               | User accounts, profiles, roles         | email (unique), role+dept                   |
| 2   | refreshtokens       | JWT refresh token storage              | token (unique), userId                      |
| 3   | passwordresettokens | Password reset flow                    | token (unique), email                       |
| 4   | courses             | Course catalog                         | courseCode+semester (unique), dept+semester |
| 5   | enrollments         | Student-course enrollment              | student+course (unique)                     |
| 6   | lessons             | Course lessons with scheduled release  | course+orderIndex                           |
| 7   | materials           | Lesson materials (videos, PDFs, docs)  | lesson                                      |
| 8   | lessonprogress      | Per-student lesson completion          | student+lesson (unique)                     |
| 9   | gradecategories     | Weighted grading categories per course | course                                      |
| 10  | assignments         | Assignments and quizzes                | course+dueDate                              |
| 11  | questions           | Quiz questions                         | assignment+orderIndex                       |
| 12  | submissions         | Student submissions                    | assignment+student (unique)                 |
| 13  | grades              | Scores, rubric results, feedback       | submission (unique), assignment+student     |
| 14  | overallgrades       | Computed final course grades           | course+student (unique)                     |
| 15  | transcripts         | Student transcript data                | student (unique)                            |
| 16  | activityevents      | Raw activity tracking events           | user+date, course+user+date, date (TTL)     |
| 17  | dailysummaries      | Aggregated daily activity              | user+date (unique)                          |
| 18  | streaks             | User consistency streaks               | user (unique)                               |
| 19  | notifications       | In-app notifications                   | user+isRead+createdAt, createdAt (TTL)      |
| 20  | auditlogs           | Append-only audit trail                | timestamp, user, action                     |
| 21  | systemconfig        | Key-value system settings              | key (unique)                                |
| 22  | reporttemplates     | Saved report configurations            | createdBy                                   |
| 23  | reportexports       | Generated report PDFs                  | template, generatedAt                       |

## Embedded Documents

- assignments.rubric: [{ criterion, levels: [{ name, points }] }]
- questions.options: [{ text, isCorrect }]
- submissions.files: [{ name, url, size }]
- submissions.answers: [{ questionId, selectedOptionIds }]
- grades.rubricScores: [{ criterion, levelName, points }]
- transcripts.entries: [{ courseId, courseName, credits, percentage, letterGrade, gpa, ... }]

## Data Lifecycle

- Activity events: auto-purged after 1 year (TTL index)
- Read notifications: auto-purged after 30 days
- Password reset tokens: auto-purge on expiry
- Refresh tokens: removed on logout or expiry
