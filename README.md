# README.md

# RLS Demo API (Rails + Postgres Row Level Security)

A minimal Rails API that demonstrates **multi-tenant data isolation enforced by PostgreSQL Row Level Security (RLS)**.

✅ What this demo shows:
- **Tenant model + `tenant_id`** on tenant-scoped tables (example: `employees`)
- **JWT auth** containing a `tenant_id` claim
- Per-request DB session setting: `SET app.tenant_id` (via `set_config`)
- **Postgres RLS policy** that restricts rows to the current tenant
- Simple endpoints to **create and list employees** where isolation is enforced at the DB level

---

## Tech Stack
- Ruby / Rails API
- PostgreSQL (local)
- JWT for auth

---

## Setup

### 1) Install dependencies
```bash
bundle install





---

```md
# docs/MULTITENANCY_RLS_DEMO.md

# Multi-Tenancy with Postgres RLS (Rails Demo) — What We Implemented

This document explains the multi-tenant approach implemented in this demo API and how it maps to the Upwork job requirements.

---

## Goal

Demonstrate a backend pattern where:
- Each restaurant group (tenant) can only access its own rows
- Isolation is enforced **at the database layer** using PostgreSQL **Row Level Security (RLS)**
- Rails remains thin: the app sets tenant context; Postgres enforces row filtering

---

## What We Built

### 1) Tenant model (multi-tenant boundary)
We created a `tenants` table and model:
- `Tenant(id, name, timestamps)`

Tenants represent “restaurant groups” / “organizations”.

---

### 2) Tenant-scoped table: employees
We used `employees` as a sample tenant-scoped dataset.

Key points:
- `employees` includes `tenant_id` (foreign key to tenants)
- `Employee belongs_to :tenant`
- `Tenant has_many :employees`

This matches the requirement:
> Tenant model + tenant_id columns on tables

---

### 3) JWT auth with tenant claim
We added a minimal JWT auth layer with a `tenant_id` claim.

Example claim payload:
```json
{
  "tenant_id": 1,
  "user_id": 1,
  "role": "admin",
  "exp": 1770885524
}
