# LogiTrack - Smart Logistics Analytics Platform

LogiTrack is a Ruby on Rails logistics operations platform built to simulate real-world shipment tracking, warehouse management, route intelligence, delivery risk monitoring, and role-based access control.

## Features

- Role-based login system
  - Admin
  - Warehouse Manager
  - Viewer
- Shipment tracking
- Auto-generated tracking numbers
- Warehouse capacity validation
- Delivery status updates
  - Pending
  - In Transit
  - Delayed
  - Delivered
- Warehouse utilisation monitoring
- Delivery risk scoring
- SLA status monitoring
- Route intelligence
- Analytics dashboard
- Pagination for large datasets
- Admin user management
- Clean enterprise-style UI

## User Roles

### Admin
- Manage users
- Create, edit and delete warehouses
- Create, edit and delete shipments
- View analytics and dashboards

### Warehouse Manager
- Create, edit and update shipments
- Mark shipments as delivered, delayed or in transit
- View warehouses
- View analytics

### Viewer
- View dashboard
- View shipments
- View warehouses
- View analytics
- No create, edit or delete access

## Tech Stack

- Ruby on Rails 7
- PostgreSQL
- HTML / ERB
- CSS
- BCrypt authentication
- Role-based authorization

## Setup Instructions

Clone the repository:

```bash
git clone YOUR_REPOSITORY_URL
cd logistics_analytics