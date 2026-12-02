# SAP CAP HANA Order Analytics

An end-to-end full-stack enterprise application built with the **SAP Cloud Application Programming Model (CAP)**, **SAP HANA Cloud (HDI)**, and **SAP Fiori Elements**. 

This project demonstrates how to combine declarative CDS modeling with native SAP HANA database artifacts—including **Sequences**, **Triggers**, and **Calculation Views**—and expose them through OData V4 to interconnected Fiori Elements applications.

---

## Architecture & Key Features

### 1. Database & Native SAP HANA Modeling (`db/`)
- **Core CDS Entities (`db/schema.cds`):**
  - `myapp.Orders`: Stores transactional order records with draft support.
  - `myapp.OrderAuditLog`: Stores automated audit trails generated at the database layer.
- **HANA Sequence (`db/src/ORDER_SEQ.hdbsequence`):**
  - Generates unique, human-readable sequential order numbers starting at `1000`.
- **HANA Row-Level Trigger (`db/src/ORDER_AUDIT_TRG.hdbtrigger`):**
  - An `AFTER INSERT` trigger on `MYAPP_ORDERS` that automatically inserts an `'ORDER_CREATED'` audit record with a system-generated UUID (`SYSUUID`) and timestamp into `MYAPP_ORDERAUDITLOG`.
- **HANA Calculation View (`db/src/CV_ORDER_SUMMARY.hdbcalculationview`):**
  - A `CUBE` calculation view sourcing `MYAPP_ORDERS` that aggregates order amounts (`SUM`) grouped by `CUSTOMER` and `STATUS`, mapped to CDS via `@cds.persistence.exists` and `@cds.persistence.calcview`.

### 2. Service Layer (`srv/`)
- **OData V4 Service (`srv/order-service.cds`):**
  - Exposes `Orders` with `@odata.draft.enabled` and `@readonly` protection on system-managed fields (`orderNumber`, `modifiedAt`).
  - Exposes `OrderSummary` (Calculation View) and `OrderAuditLog` as read-only analytical/audit endpoints.
- **Custom Service Logic (`srv/order-service.js`):**
  - Implements a `before('CREATE', Orders)` handler in ES Module syntax that queries `"ORDER_SEQ".NEXTVAL FROM DUMMY` before persisting new orders.

### 3. SAP Fiori Elements UI (`app/`)
- **Manage Orders (`app/orders`):** List Report and Object Page for creating, editing, and managing orders with draft handling.
- **Order Summary (`app/ordersummary`):** Analytical List Report displaying real-time aggregated order totals from `CV_ORDER_SUMMARY`.
- **Two-Way Navigation (`app/*/annotations.cds`):** Cross-navigation links allowing users to jump seamlessly between `Orders` and `OrderSummary`.

---

## Project Structure

```text
├── app/
│   ├── orders/                  # Fiori Elements UI for transactional Orders
│   ├── ordersummary/            # Fiori Elements UI for Calculation View summary
│   └── services.cds             # Central UI annotation imports
├── db/
│   ├── src/
│   │   ├── .hdiconfig           # HDI build plugin mappings
│   │   ├── CV_ORDER_SUMMARY.hdbcalculationview
│   │   ├── ORDER_AUDIT_TRG.hdbtrigger
│   │   └── ORDER_SEQ.hdbsequence
│   ├── cds-views.cds            # Proxy entity for Calculation View
│   └── schema.cds               # Core CDS data model
├── srv/
│   ├── order-service.cds        # OData V4 service definitions
│   └── order-service.js         # Sequence consumption handler
└── package.json
```

---

## Prerequisites

- **Node.js** (v20 or higher) & **SAP CDS DK** (`@sap/cds-dk`)
- **SAP BTP Account** with an active **SAP HANA Cloud** instance
- **Cloud Foundry CLI** (`cf`) logged into your target space

---

## Setup & Local Hybrid Execution

Because native HANA sequences, triggers, and calculation views require an HDI container rather than SQLite, run the project in **hybrid mode**:

1. **Clone the repository and install dependencies:**
   ```bash
   git clone https://github.com<YOUR_USERNAME>/sap-cap-hana-order-analytics.git
   cd sap-cap-hana-order-analytics
   npm install
   ```

2. **Log in to Cloud Foundry and deploy to SAP HANA Cloud:**
   ```bash
   cf login
   cds deploy --to hana
   ```
   *(This provisions the HDI container, deploys all CDS tables and native HANA artifacts, and binds credentials to `.env`.)*

3. **Start the CAP server in hybrid mode:**
   ```bash
   cds watch --profile hybrid
   ```

4. **Open the Fiori Apps:**
   - **Orders App:** `http://localhost:4004/orders/index.html`
   - **Order Summary App:** `http://localhost:4004/ordersummary/index.html`

---

## Tech Stack

- **Backend:** SAP CAP (`@sap/cds`), Node.js (ES Modules)
- **Database:** SAP HANA Cloud, SAP HANA Deployment Infrastructure (HDI)
- **Frontend:** SAPUI5 / SAP Fiori Elements (OData V4)
