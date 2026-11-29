<div align="center">

# 🧾 Bills System

### Fast, clean and responsive sales invoicing, built with Flutter & Supabase

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Supabase](https://img.shields.io/badge/Supabase-3ECF8E?style=for-the-badge&logo=supabase&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?style=for-the-badge&logo=postgresql&logoColor=white)
![Bloc](https://img.shields.io/badge/State-Bloc%2FCubit-6C63FF?style=for-the-badge)

</div>

---

## 📑 Table of Contents

- [📖 Overview](#-overview)
- [✨ Features](#-features)
- [🛠️ Tech Stack](#️-tech-stack)
- [🗂️ Project Structure](#️-project-structure)
- [🧭 Navigation & Layout](#-navigation--layout)
- [📱 Screens](#-screens)
- [🗄️ Database Design](#️-database-design)
- [🚀 Getting Started](#-getting-started)
- [📄 License](#-license)

---

## 📖 Overview

The idea behind the app is simple: **set up your master data once, then issue invoices quickly.** ⚡

| Step | What you do |
|:---:|---|
| 1️⃣ | Define your **company** information |
| 2️⃣ | Define item **types** and **units** (e.g. *Beverages*, *Piece*, *Box*) |
| 3️⃣ | Create **items** with a code, type, unit and default selling price |
| 4️⃣ | Register your **clients** |
| 5️⃣ | Create **sales invoices** with automatic totals, discounts, net, paid and remaining balance |
| 6️⃣ | Analyze everything in the **sales report** 📊 |

---

## ✨ Features

- 🧩 **Feature-first Clean Architecture** (data / domain / presentation)
- 📱💻 **Fully responsive**: sidebar on wide screens, drawer on small ones
- 🔍 **Searchable dropdowns** for clients and items
- 🧮 **Live calculations**: line total, bills total, discount, net and rest
- 🔄 **Discount sync**: type a percentage or a value and the other updates automatically
- ✏️ **Edit & delete** saved invoices (with confirmation)
- 💾 **Draft persistence**: switch pages without losing your unsaved invoice
- ⚛️ **Atomic saves** using Supabase RPC functions (header + lines in one transaction)
- 🚨 **Unified error handling** with `AppException` and snackbars

---

## 🛠️ Tech Stack

| Layer | Technology |
|---|---|
| 🎨 UI | Flutter (Material) |
| 🧠 State management | `flutter_bloc` (Cubit) |
| 💉 Dependency injection | `injectable` + `get_it` |
| ☁️ Backend / Database | Supabase (PostgreSQL + RPC) |
| 🏛️ Architecture | Feature-first Clean Architecture |

---

## 🗂️ Project Structure

Each tab is a self-contained feature with its own layers:

```
lib/
├── core/
│   ├── error/                  # AppException (unified error handling)
│   └── resources/              # colors, styles, shared widgets
└── presentation/
    └── main_layout/
        ├── main_layout.dart    # Sidebar / Drawer + page switching
        └── tabs/
            ├── company_data/
            ├── types/
            ├── units/
            ├── items/
            ├── clients/
            ├── sales_invoice/
            │   ├── data/
            │   │   ├── model/          # InvoiceModel, InvoiceLine, InvoiceItem
            │   │   └── data_source/    # Supabase data source
            │   ├── domain/
            │   │   └── use_case/       # InvoicesUseCase
            │   └── presentation/
            │       ├── view/           # SalesInvoice page + sections/cards
            │       └── view_model/     # InvoicesCubit + InvoicesState
            └── sales_report/
```

🔁 **Data flow:**

```
View  →  Cubit  →  UseCase  →  RemoteDataSource (Supabase)
  ↑                                      │
  └──────────── new State ◄──────────────┘
```

Errors from the data layer are wrapped in `AppException` and shown to the user through the Cubit state.

---

## 🧭 Navigation & Layout

`MainLayout` provides the app shell:

- 🖥️ **Wide screens (≥ 900 px):** permanent sidebar on the left.
- 📱 **Narrow screens (< 900 px):** the sidebar becomes a drawer opened from the app bar.

| 🖥️ Wide | 📱 Mobile (Drawer) |
|:---:|:---:|
| ![Main layout - wide](https://github.com/user-attachments/assets/1e983cd7-958c-4ee5-ac34-7949b9c7665f) | ![Main layout - mobile](https://github.com/user-attachments/assets/4c5ad25c-38ca-4065-93e6-ec667efc9005) |

---

## 📱 Screens

### 🏢 1. Company Data

Stores the company's basic information (name, contact details, etc.) used across the system.

![Company Data](https://github.com/user-attachments/assets/1640af56-5f94-48a3-8684-80fd8d5d7353)

---

### 🏷️ 2. Types

Manage item categories. Each item belongs to a type, which keeps the catalog organized.

- ➕ Add · ✏️ Edit · 🗑️ Delete

![Types](https://github.com/user-attachments/assets/84dbf682-85d2-4bd0-9a46-84e62b1c9463)

---

### 📏 3. Units

Manage units of measure (piece, box, kg, ...). Units are linked to items and shown on invoice lines.

- ➕ Add · ✏️ Edit · 🗑️ Delete

![Units](https://github.com/user-attachments/assets/f029de38-2d20-4b68-a286-476d0866fd98)

---

### 📦 4. Items

The product catalog. Each item has:

- 🔢 An auto-generated **item code**
- 📝 A **name**
- 🏷️ A **type** and 📏 a **unit**
- 💲 A default **selling price**

Items are searchable from the invoice screen's dropdown.

![Items](https://github.com/user-attachments/assets/bb908e1c-4f70-42e6-9be3-b10c65d83ca7)

![Items - form](https://github.com/user-attachments/assets/75898643-d4e3-4a23-9bc1-2920432330d6)

---

### 👥 5. Clients

Manage customers: number, name, phone and address. Clients are picked by name (with search) when creating an invoice.

![Clients](https://github.com/user-attachments/assets/39a796e5-edfa-4c8f-996d-63a66d75a7a9)

![Clients - form](https://github.com/user-attachments/assets/70ef8e59-2a32-4188-a315-484360a48ee7)

---

### 🧾 6. Sales Invoice

The core screen of the app, split into two collapsible sections and two tables.

#### 📋 Invoice Details

| Field | Description |
|---|---|
| 📅 Bill Date | Chosen with a date picker |
| 🔢 Bill Number | Auto-generated by the database (read-only) |
| 👤 Client | Searchable dropdown |
| 📦 Item | Searchable dropdown; the selling price is filled automatically and can be overridden |
| 💲 Price · 🔢 Quantity · 🏷️ Discount | Per-line values; the line total updates live |
| ➕ Add | Pushes the line into the invoice |

#### 💰 Totals & Payment

| Field | Formula |
|---|---|
| 🧮 Bills Total | Sum of `price × quantity − discount` for all lines |
| 🎯 Discount | Percentage **or** value (the two stay in sync) |
| ✅ Net | `total − discount` (never below zero) |
| 💵 Paid | Amount paid by the client |
| ⏳ Rest | `net − paid` |

#### 📊 Tables

- 🛒 **Items table:** lines of the invoice being edited, with edit / remove per line.
- 🗃️ **Invoices table:** all saved invoices, with edit / delete (delete asks for confirmation).

#### ✏️ Editing an invoice

Pressing edit on a saved invoice loads its lines from the database, fills the form and switches the title to *Edit Invoice #N*. Saving then calls the update function instead of create.

#### 💾 Draft persistence

Sidebar pages are rebuilt every time you switch between them, which would normally wipe an unsaved invoice. To avoid losing work, the page stores an `InvoiceDraft` (lines, client, date, discounts, paid amount and text fields) inside `InvoicesCubit`, which lives above the page. Returning to the screen restores the draft. 🔙

The draft is cleared after a successful save ✅ or when the user presses **Cancel** ❌.

| 📋 Details | 💰 Totals & Payment |
|:---:|:---:|
| ![Details](https://github.com/user-attachments/assets/24663fe2-e1b4-473e-bb70-b013cafa1309) | ![Totals](https://github.com/user-attachments/assets/aefc4b5e-0d95-4fda-9bea-bc0de18d77e2) |

![Sales Invoice - tables](https://github.com/user-attachments/assets/eeb6e504-b5f4-4c10-99c3-44acd8fe0218)

---

### 📊 7. Sales Report

Reporting view over the sales data, for reviewing invoices and totals.

![Sales Report](https://github.com/user-attachments/assets/a5c940ae-3256-454c-a95b-ecbaef070693)

---

## 🗄️ Database Design

Supabase (PostgreSQL) tables used by the invoice feature:

| Table | Purpose |
|---|---|
| 👥 `clients` | Customers (`id`, `number`, `name`, `phone`, `address`) |
| 📦 `items` | Products (`id`, `item_code`, `name`, `selling_price`, `unit`) |
| 📏 `units` | Units of measure |
| 🧾 `invoices` | Invoice header (`bill_number`, `bill_date`, `client_id`, `bills_total`, `percent_discount`, `value_discount`, `net`, `paid_up`, `rest`) |
| 🛒 `invoice_items` | Invoice lines (`invoice_id`, `item_id`, `quantity`, `selling_price`, `discount`) |

Invoices are written through two **RPC functions**, so the header and all lines are saved atomically in a single transaction:

- 🆕 `create_invoice(p_bill_date, p_client_id, p_percent, p_value, p_paid, p_items)`
- 🔄 `update_invoice(p_id, ...same params...)`

Both return the invoice number, which the UI shows in a confirmation snackbar. 🎉

---

## 🚀 Getting Started

```bash
# 1. Clone the repository
git clone https://github.com/<your-username>/<your-repo>.git
cd <your-repo>

# 2. Install dependencies
flutter pub get

# 3. Generate dependency injection code
dart run build_runner build --delete-conflicting-outputs

# 4. Configure Supabase
#    Add your project URL and anon key where Supabase.initialize(...) is called.

# 5. Run
flutter run
```

---

## 📄 License

Add your license here (e.g. MIT).

<div align="center">

Made with ❤️ using Flutter

</div>
