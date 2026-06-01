# LMS — Feature Summary

## Project Overview

A university Learning Management System built on the MERN stack. B2B platform serving Students, Instructors, and Administrators. Core goal: centralize course materials, assessments, and engagement tracking.

---

## 🥇 Must-have (MVP) — 9 Features

| #   | Feature                       | Dependencies     | Spec File                                         |
| --- | ----------------------------- | ---------------- | ------------------------------------------------- |
| 1   | **User Management & Roles**   | —                | `.opencode/features/user-management.md`           |
| 2   | **Course Management**         | 1                | `.opencode/features/course-management.md`         |
| 3   | **Content Delivery**          | 2                | `.opencode/features/content-delivery.md`          |
| 4   | **Assignments & Assessments** | 1, 2             | `.opencode/features/assignments-assessments.md`   |
| 5   | **Gradebook**                 | 1, 2, 4          | `.opencode/features/gradebook.md`                 |
| 6   | **Student Activity Tracking** | 1, 2, 3, 4       | `.opencode/features/student-activity-tracking.md` |
| 7   | **Admin Dashboard**           | 1, 2, 6          | `.opencode/features/admin-dashboard.md`           |
| 8   | **Notifications**             | 1, 2, 3, 4, 5, 6 | `.opencode/features/notifications.md`             |
| 9   | **Analytics & Reporting**     | 1, 2, 5, 6       | `.opencode/features/analytics-reporting.md`       |

## 🥈 Phase 2 (Nice-to-have)

| #   | Feature                                   | Dependencies | Spec File                                   |
| --- | ----------------------------------------- | ------------ | ------------------------------------------- |
| 10  | **Communication** (announcements, forums) | 1, 2         | `.opencode/features/communication.md`       |
| 11  | **Calendar & Scheduling**                 | 2, 4         | `.opencode/features/calendar-scheduling.md` |

## ❌ Skipped

- Syllabus Management
- File Storage (basic uploads kept within Content Delivery)
- Collaboration / Group Projects
- LTI / Integrations (including SSO)

## Key Design Decisions

- **Auth**: JWT-based, email/password only (no SSO), Admin-created accounts
- **Roles**: Student, Instructor, Admin (no sub-roles for MVP)
- **Course structure**: Lessons → Materials, scheduled release, completion-gated
- **Grading**: Points-based with weighted categories, fixed letter-grade scale (A+ through F)
- **Activity Tracking**: Replaces traditional attendance — tracked events: content views, assignment submissions, quiz attempts only (no login/session tracking). Calendar heatmap visualization. No streak notifications.
- **Reports**: Custom builder, PDF export, tabular only (no charts)
- **Notifications**: In-app only (no email), plain text
