# Currency Exchange Rate Calculator

A lightweight iOS currency exchange rate calculator built as a home task project, designed with scalability, testability, and financial correctness in mind.

The project demonstrates a Clean Architecture approach with a custom unidirectional data flow inspired by modern state management patterns, while avoiding heavy external framework dependencies in core business logic.


---

## 🎯 Overview

This app allows users to:

- Convert between currencies in real time
- Select from available currencies 
- Swap conversion direction 

The focus is not just functionality, but **architecture quality, safety, and product thinking**.

---

## 📐 Architecture Decision Records (ADRs)

All major decisions are documented in the ADR folder:

- 📄 [ADR-001: Clean Architecture + Custom Unidirectional Data Flow](./ADRs/ADR-001.md)
- 📄 [ADR-002: Use Decimal for Monetary Amounts](./ADRs/ADR-002.md)
- 📄 [ADR-003: Auto Refresh Exchange Rates in Exchange View](./ADRs/ADR-003.md)
- 📄 [ADR-004: Simplify Exchange Direction Interaction](./ADRs/ADR-004.md)

---

## 💱 Currency Swap UX Proposal (ADR-004)

One of the key UX improvements in this project is the **Currency Swap Direction Model**.

Instead of swapping Base/Quote fields, the UI:

- Keeps currency inputs fixed in position
- Uses a directional arrow to indicate conversion flow
- Reduces UI movement and cognitive overhead

### Benefits

- More stable visual layout
- Faster user comprehension
- Less cognitive load during repeated conversions
- Cleaner interaction model for financial workflows

This approach is intentionally documented as a **product-facing UX proposal** for the Product Team to review


---

## 🏗 Architecture

The project is built using:

- **Clean Architecture**
- **Custom Unidirectional Data Flow**
- Strict separation between Domain, Data, and Presentation layers
- Framework-independent state management for core logic

This ensures:

- High testability
- Predictable state transitions
- Long-term maintainability
- Reduced dependency risk in financial-critical logic

---

## 📦 Planned Improvements

### 1. Modularization (Swift Packages)

The project will be split into modular components:

### Benefits:

- Better separation of concerns
- Improved scalability
- Reusable components across features

---

### 2. Custom Currency Text Field

A specialized input component for financial data entry.

### Goals:

- Fixing current TextField glitches 
- Input validation improvment with paste support
- Currency-aware formatting
- Safe decimal input handling
- Locale-aware separators
- Prevention of invalid numeric states
- Reusable across all financial screens

---

### 3. Accessibility & Dynamic Type Improvements

Improve usability for all users, including accessibility-first design considerations

### Goals:

- Full **VoiceOver support** across all currency input and conversion components
- Proper **accessibility labels and hints**
- Fully support **Dynamic Type scaling across all UI**
- Ensure currency input fields expand gracefully with larger text sizes

### 4. Better support for different screen sizes

Create Layout dedicated for larger screen sizes, or foldable ;) iPhones 

### Goals:

- iPadOS support with dedicated layout
- Imporved landscape support 

## 🧠 Summary

This project demonstrates both engineering discipline and product thinking:

- Strong architectural foundation for financial correctness
- Explicit documentation of design decisions via ADRs
- UX experimentation aimed at reducing friction in core user flows
- Forward-looking modular design for scalability

It is structured as a production-ready foundation rather than a simple demo app.

---

## 🖼️ Screenshot

![](./screenshots/screenshot.png )