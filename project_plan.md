# 📱 Retail Banking Mobile App – Features Overview

This document describes the functional scope of the **retail banking mobile application** intended for **normal bank clients** (individual users). The app focuses on **simplicity, trust, and daily banking needs**.

---

## 🏠 1. Home (Accounts & Cards)

**Goal:** Provide users with a clear and reassuring overview of their financial situation.

### 1.1 Balance Overview

* Display total available balance
* Option to hide/show balance (privacy mode)
* Currency indicator
* Last update timestamp

### 1.2 Cards Management

* Swipeable cards carousel (debit / credit)
* Card information:

  * Card type
  * Last 4 digits
  * Expiry date
  * Card status (active / frozen)
* Card actions:

  * Freeze / unfreeze card
  * View card details
  * View card transactions

### 1.3 Quick Actions

* Send money
* Pay bills
* Mobile recharge / top-up
* QR / instant payment

### 1.4 Recent Transactions

* Display last 3–5 transactions
* Transaction details:

  * Description
  * Date
  * Amount
  * Income / expense indicator
* Access full transaction history

---

## 💳 2. Services

**Goal:** Allow users to access payments, banking products, and value-added services.

### 2.1 Bill Payments

* Electricity
* Water
* Gas
* Internet & phone
* Government services

### 2.2 Transfers & Payments

* Internal bank transfers
* External transfers
* International transfers (if supported)

### 2.3 Financing & Banking Products

* Home financing
* Car loan
* Personal loan
* Savings accounts
* Investment or term deposit products

Each service includes:

* Short description
* Eligibility or requirements summary
* Call-to-action (apply / learn more)

### 2.4 Additional Banking Services

* Checkbook request
* Card replacement request
* Account certificates
* Standing orders

---

## 🗺️ 3. Map (ATMs & Branches)

**Goal:** Help users locate physical banking services easily.

### 3.1 Interactive Map

* Display ATMs and bank branches
* Current user location
* Zoom and navigation controls

### 3.2 Filters

* ATMs only
* Branches only
* Open now
* Services available

### 3.3 Location Details (Bottom Sheet)

* Name and type (ATM / Branch)
* Address
* Distance from user
* Opening hours
* Available services

---

## 👤 4. Profile & Settings

**Goal:** Allow users to manage their account, security, and app preferences.

### 4.1 User Profile

* Full name
* Phone number
* Email address
* Account number / IBAN
* KYC verification status

### 4.2 Security Settings

* Change password / PIN
* Enable / disable biometric authentication
* Two-factor authentication (2FA)
* Trusted devices management

### 4.3 App Preferences

* Dark mode / Light mode
* Language selection
* Notification preferences
* Accessibility options

### 4.4 Support & Help

* Contact customer support
* FAQs
* Report a problem
* Legal & privacy information
* Logout

---

## 🔐 Cross-Cutting Features

These features apply across the entire application:

* Secure authentication (PIN / biometrics)
* Session timeout
* Encrypted data storage
* Error handling & user-friendly messages
* Offline handling (read-only where applicable)

---

## 🎯 Design Principles

* Simple and calm UI
* User-first language (no banking jargon)
* Accessibility-friendly
* Performance optimized for low-end devices
* Consistent light & dark themes

---

This file serves as the **functional reference** for product, design, and development teams.
