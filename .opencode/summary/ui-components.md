# UI Component Summary — University LMS

## Theme: Midnight & Gold

| Token             | Color | Hex       |
| ----------------- | ----- | --------- |
| Primary (Navy)    | ██    | `#0F172A` |
| Accent (Gold)     | ██    | `#F59E0B` |
| Secondary (Blue)  | ██    | `#3B82F6` |
| Success (Emerald) | ██    | `#10B981` |
| Surface           | ██    | `#FFFFFF` |
| Background        | ██    | `#F8FAFC` |

**Font:** Inter (sans), JetBrains Mono (code)

## Component Inventory: 33 Components

### Layout (5)

AppShell, TopNav, Sidebar, NotificationBell, UserMenu

### Data Display (8)

StatCard, DataTable, CourseCard, LessonItem, MaterialCard, AssignmentRow, SubmissionRow, GradeCell

### Form & Input (6)

FileUploader, RichTextEditor, RubricBuilder, QuizQuestionForm, SearchBar, QuizTaker

### Feedback & Status (8)

Badge, ProgressBar, CalendarHeatmap, StreakBadge, Toast, Modal, EmptyState, LoadingSkeleton

### Specialized (6)

VideoPlayer, PDFViewer, GradeDistributionChart, AuditLogItem, ReportBuilder, ActivityAlert

## Key Design Decisions

- Navy + Gold gives a premium, university-crest feel
- Consistent rounded-xl cards with subtle shadows
- Badge system for status: ✅ green, ⏳ amber, ❌ red, ℹ️ blue
- Heatmap + streak for activity visualization
- No chart library — grade distribution is tabular
