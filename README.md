# Task Management Application

A clean, responsive, and standalone Task Management application built using Flutter. This project delivers a dedicated utility interface for task tracking with local storage persistence, decoupling user interface components from business logic layers.

## 🚀 Key Deliverables Met

* **Single-Screen Task Board:** An intuitive main interface designed entirely for adding, tracking, and removing day-to-day objectives.
* **Persistent Task State Lifecycle:**
  * **Addition Workflow:** Appends new entries dynamically with an active state tag (`TODO:`) directly into persistent memory storage.
  * **Mark Complete (Status Toggle):** Seamlessly toggles state tracking prefixes (`DONE:`) to instantly apply visual strike-through text styling and greyed-out checkboxes.
  * **Standalone Deletions:** Safely removes individual tasks from local persistent records via target indexes.
* **Automated Offline Sync:** Instantly updates and re-maps the view layout upon application startup using reactive lifecycle handlers (`initState`).

---

## 🛠️ Project Architecture & Subsystems

The standalone project directory maps out cleanly under standard design separations:

```text
lib/
│
├── Controller/
│   └── ListController.dart      
│
├── Model/
│   ├── Custombutton.dart         
│   └── Customtextformfield.dart  
│
├── View/
│   └── Homepage.dart            
│
└── main.dart                    