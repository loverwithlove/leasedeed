# WEBSITE_SPEC.md - LeaseDeed (Confidential Lease Platform)

> **NOTE:** This file is for the frontend developer. After the website is created, this file can be deleted from the repository.

## General Description

LeaseDeed is a commercial lease management platform with encrypted lease terms. Lease agreements remain private until decrypted by authorized parties.

## Website Structure

### Home Page (/)

**Header:**
- Logo "LeaseDeed" (click → home)
- Navigation:
  - "Leases" (click → /leases)
  - "Create Lease" (click → /create-lease)
  - "My Leases" (click → /my-leases)
  - "Payments" (click → /payments)
- "Connect Wallet" button

**Hero:**
- Title: "Private Lease Management"
- Subtitle: "Manage commercial leases with encrypted terms"
- Button "View Leases" (click → /leases)

**Features:**
- "Encrypted Terms" - lease terms stay private
- "Private Payments" - payment amounts encrypted
- "Secure Signing" - digital signatures with encryption
- "Confidential Management" - lease management without exposure

### Page "Leases" (/leases)

**Lease List:**
- Cards for each lease:
  - Lease ID
  - Property Address (encrypted, shown as "***")
  - Tenant/Landlord (encrypted)
  - Monthly Rent (encrypted, shown as "***")
  - Status (Draft, Active, Expired)
  - Button "View Details"
  - Button "Sign" (if draft)

**Filters:**
- By Status
- By Property Type
- By Date
- Search bar

### Page "Create Lease" (/create-lease)

**Form:**
- Field "Property Address" (text, will be encrypted)
- Field "Tenant Wallet Address" (address input)
- Field "Monthly Rent" (number, will be encrypted)
- Field "Lease Duration" (months)
- Field "Start Date" (date picker)
- Field "Terms" (textarea, will be encrypted)
- Field "Deposit" (number, will be encrypted)
- Button "Encrypt & Create Lease"
  - On click: encrypts terms and creates lease
  - Shows "Lease created successfully"
  - Redirects to /leases

### Page "My Leases" (/my-leases)

**Tabs:**
- "Active Leases" (current leases)
- "Pending" (leases awaiting signature)
- "Expired" (expired leases)

**Tab "Active Leases":**
- List of active leases
- Monthly rent (encrypted, button "Decrypt")
- Terms (encrypted, button "Decrypt")
- Next payment date
- Button "Make Payment"
- Button "View Lease"
- Button "Terminate Lease"

### Page "Lease Details" (/lease/[leaseId])

**Lease Information:**
- Property address (encrypted, button "Decrypt")
- Tenant/Landlord info
- Monthly rent (encrypted, button "Decrypt")
- Terms (encrypted, button "Decrypt")
- Start/End dates
- Payment history (encrypted amounts)
- Button "Decrypt Lease" - decrypt all terms
- Button "Sign Lease" (if not signed)
- Button "Make Payment"

### Page "Payments" (/payments)

**Payment List:**
- Table of payments:
  - Columns: Lease ID, Amount (encrypted), Date, Status, Actions
  - Button "Decrypt Amount"
  - Button "View Transaction"
- Button "Make Payment" - pay rent
  - Opens payment form
  - Amount encrypted before submission

## Common UI Elements

### Modals

**Modal "Lease Details":**
- Full lease information
- Encrypted fields shown as "***"
- Button "Decrypt Lease"
- Button "Sign"
- Button "Close"

**Modal "Make Payment":**
- Lease info
- Amount (encrypted)
- Payment method
- Button "Encrypt & Pay"
- Button "Cancel"

**Modal "Decrypt Lease":**
- Warning: "Decrypting will reveal lease terms. Continue?"
- Buttons: "Cancel", "Confirm Decrypt"

### Notifications

- "Lease created successfully" (green)
- "Lease signed successfully" (green)
- "Payment processed successfully" (green)
- "Lease decrypted" (info)

### Loading

- "Encrypting lease..."
- "Creating lease..."
- "Processing payment..."
- "Decrypting lease..."

## Navigation

- `/` - Home
- `/leases` - Browse leases
- `/create-lease` - Create lease
- `/lease/[id]` - Lease details
- `/my-leases` - My leases
- `/payments` - Payments

## Design

- Real estate/legal theme
- Professional design
- Encrypted data as "***"
- Responsive design

## Technical Requirements

- Web3 wallet integration
- Zama FHEVM for lease encryption
- Display encrypted data as "***"
- Digital signature support
- Payment processing
- Decryption on authorized request

