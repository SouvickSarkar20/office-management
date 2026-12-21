# V1 Implementation Plan & Backlog

## Delivery Phases
- **Phase A**: Repository & Monorepo Skeleton (`TM-01`)
- **Phase B**: Backend Core, Simple Admin Auth & Migrations (`TM-02`, `TM-03`)
- **Phase C**: Task Module Backend (`TM-05`–`TM-11`, `TM-16`–`TM-20`)
- **Phase D**: Frontend App & Views (`TM-12`–`TM-15`, `TM-18`–`TM-20`)
- **Phase E**: Verification & Polish

## Key V1 Decisions
1. **Simple Admin Auth**: Seeded Admin user (`admin@office.local`) via `.env` with Argon2 + JWT.
2. **No Real-Time Clocks**: Manual time entries only (`work_date`, `hours`, `note`, `billable`).
3. **Modular Monolith**: All 9 office modules have skeleton folders so future phases slot in cleanly.
