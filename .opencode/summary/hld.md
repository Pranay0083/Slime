# HLD Summary — University LMS

## Subsystems

| Subsystem        | Tech                                     | Purpose                              |
| ---------------- | ---------------------------------------- | ------------------------------------ |
| **Frontend SPA** | React 18 + Vite + Zustand + Tailwind CSS | Student, Instructor, Admin views     |
| **Backend API**  | Express.js + Mongoose + Socket.io        | REST + real-time, 12 service modules |
| **Database**     | MongoDB Atlas                            | All structured data                  |
| **File Storage** | Cloudflare R2                            | Videos, PDFs, docs, avatars, reports |
| **Email**        | Nodemailer + SMTP                        | Account activation, password reset   |

## Tech Stack

- **Frontend:** React 18, Vite, Zustand, Tailwind CSS, React Router v6, Axios, Socket.io-client, TipTap, TanStack Table
- **Backend:** Node.js 20, Express.js, Mongoose 8, Zod, jsonwebtoken, bcryptjs, Multer, Socket.io, Nodemailer, Puppeteer, ClamAV
- **Infrastructure:** Render (Web Service + Static Site), GitHub Actions (CI/CD)

## Deployment

- **Branch strategy:** `main` (development) → `prod` (production, auto-deploys)
- **Hosting:** Backend on Render Web Service, Frontend on Render Static Site
- **CI/CD:** GitHub Actions — lint → test → build → deploy on push to `prod`

## Key Design Decisions

- Monolithic Express backend (no microservices for MVP)
- JWT auth (15min access + 7 day refresh tokens)
- Activity events tracked: content views, assignment submissions, quiz attempts only
- Calendar heatmap (GitHub-style) for activity visualization
- File uploads scanned with ClamAV before storage
- Centralized error handling with Zod validation
- In-app notifications only (no email notifications), delivered via Socket.io
- No error monitoring (Sentry) for MVP
