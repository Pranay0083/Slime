# Data Requirements Reference

This document lists every screen and the exact data it needs. Used as input for API design.

## Authentication (No Auth Required)

### Login Page

- No data (static form)

### Forgot/Reset Password

- No data (form submission only)

## Shared (All Logged-in Pages)

- Current user: id, name, avatar, role
- Unread notification count

## Student Screens

### Student Dashboard

- Calendar heatmap: [{ date: string, count: number }] (365 days)
- Current streak: number
- Longest streak: number
- Enrolled courses: [{ id, title, courseCode, instructorName, lessonProgress: { completed, total }, assignmentProgress: { submitted, total } }]

### Student Course View

- Course: { id, title, code, instructorName, semester, credits, description, syllabus }
- Lessons: [{ id, title, orderIndex, releaseDate, materialCount, isCompleted, isLocked, lockedReason, requireCompletion }]
- Overall progress: { completedLessons, totalLessons, percentage }

### Student Assignment List

- Course context: { id, title }
- Assignments: [{ id, title, type, dueDate, lateDeadline, latePenalty, totalPoints, status (submitted|draft|not_submitted|late|graded), grade: { score, maxPoints, isReleased }, submissionId }]

### Student Submission Page

- Assignment: { id, title, description, type, dueDate, lateDeadline, latePenalty, totalPoints, allowedFileTypes }
- Existing submission: { files: [{ name, url, size }], textAnswer, submittedAt, isLate }
- Grade (if released): { score, feedback, rubricBreakdown }

### Student Quiz View

- Quiz: { id, title, totalPoints, questions: [{ id, text, options: [{ id, text }], points, type }] }
- Time limit: number (minutes)
- Existing attempt (if resuming): { selectedAnswers }
- Results (if submitted): { score, totalPoints, answers: [{ questionId, isCorrect, correctAnswer, earnedPoints }] }

### Student Gradebook

- Course: { id, title }
- Overall grade: { percentage, letterGrade, gpa }
- Course stats: { average, stdDev, min, max }
- Grade categories: [{ name, weight, earnedPoints, totalPoints, percentage }]
- Per-assignment: [{ assignmentName, type, category, score, maxPoints, average, isSubmitted }]
- Grade distribution: { A+: n, A: n, A-: n, ... F: n }
- Student info: { name, studentId }

### Student Transcript

- Student: { name, studentId }
- Entries: [{ courseName, courseCode, semester, credits, percentage, letterGrade, gpa }]
- Overall: { overallGpa, totalCredits }

### Student Profile

- User: { id, name, studentId, email, department, avatarUrl, bio, role }

## Instructor Screens

### Instructor Dashboard

- Courses: [{ id, title, studentCount, assignmentCount, ungradedSubmissionCount }]
- Needs attention: [{ type, message, link }]
- Quick stats: { totalStudents, avgGradePerCourse, totalUngraded }

### Instructor Course Manage

- Course: { id, title, code, instructorName, semester, credits, description, syllabus }
- Lessons with materials: [{ id, title, orderIndex, releaseDate, requireCompletion, materials: [{ id, type, title }] }]

### Instructor Assignment Manage

- Course: { id, title }
- Grade categories: [{ id, name, weight }]
- Existing assignments: [{ id, title, type, totalPoints, dueDate, submissionCount, gradedCount }]

### Instructor Gradebook

- Course: { id, title }
- Grade categories: [{ id, name, weight }]
- Students with grades: [{ userId, name, assignments: [{ assignmentId, name, score, maxPoints }], overallPercentage, letterGrade }]
- Per-assignment stats: { average, stdDev, min, max }
- Class stats: { overallAverage, stdDev, min, max }

### Instructor Submission Review

- Assignment: { id, title, totalPoints, rubric }
- Submissions list: [{ studentId, studentName, fileUrl, submittedAt, isLate, grade: { score, isReleased } }]
- Single submission detail: { fileContent, rubricScores, feedback }

### Instructor Student Activity

- Student list: [{ studentId, name, streak, lessonProgress%, assignmentProgress%, alertLevel }]
- Individual heatmap: { dates: [{ date, count }] }
- Individual stats: { streak, longestStreak, lessonProgress, assignmentProgress, onTimeRate, lastActive }

## Admin Screens

### Admin Dashboard

- Platform stats: { totalUsers (by role), totalCourses, dailyActiveUsers, weeklyActiveUsers, newUsersThisWeek }
- Recent activity: [{ timestamp, user, action, target }] (last 20)
- Alerts: [{ type, message, link }]

### Admin User Management

- User list: [{ id, name, email, role, department, isActive, createdAt }] (paginated)
- Filters: search, department, role, status
- Departments list

### Admin Course Management

- Course list: [{ id, code, title, department, instructors: [{ name }], semester }] (paginated)
- Filter: instructor list

### Admin Audit Logs

- Audit logs: [{ timestamp, userName, action, target, details }] (paginated, filterable)
- Filters: userSearch, actionType, dateFrom, dateTo

### Admin Analytics Builder

- Filter options: courses list, departments list, semesters list
- Report results: { totalStudents, passCount, failCount, gradeDistribution, rows: [{ studentName, studentId, courseName, percentage, letterGrade, gpa }] }

### Admin System Config

- Grade scale (read-only)
- Current config: { sessionTimeout, passwordMinLength, requireUppercase, requireNumber, lockoutAttempts, lockoutDuration, autoGenerateKeys }

### Admin Profile

- Same as Student Profile (but editable fields: name, email, avatar)
