# Task Management Module — R&D Summary

## 1. Office Definition of a Task
A task represents a unit of software/engineering work (feature, bug fix, documentation, PR review, DevOps, research spike, QA, or maintenance) linked to code repositories, pull requests, documents, ownership, status workflow, and logged effort.

## 2. V1 Scope Boundaries
- **Included in V1**:
  - Simple seeded Admin account (with Admin/Manager/Member role architecture ready).
  - Sequential project task keys (e.g., `OMS-1`, `OMS-2`).
  - Fixed task types with colours/labels, priorities, and free-text labels.
  - Enforced status workflow (`Backlog -> To Do -> In Progress -> In Review -> Done`, plus `Blocked` and `Cancelled`) with reopen logging.
  - Optimistic locking (`version`), soft delete/restore, comments, activity audit trail, external links (GitHub/Docs), and **manual time entries** against estimates.
  - Views: Dashboard Summary, My Work, Project Kanban Board, Task List, and Task Detail.
- **Deferred (V1.1+)**:
  - Real-time live timer / clock tracking.
  - Subtasks & blocking dependencies.
  - File attachments, email notifications, GitHub webhooks, saved filter views, Lead role, and customizable statuses/types.
