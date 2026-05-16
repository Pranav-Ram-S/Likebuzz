# College Bus Management App (LIKEbuzz) - Documentation

## 1. Project Overview
The **College Bus Management App (LIKEbuzz)** is a smart, comprehensive solution designed to simplify and digitize college transportation. It provides a unified platform for students, drivers, and administrators to interact, manage logistics, and track bus-related activities seamlessly.

The application leverages a role-based access control system, ensuring each user type (Admin, Student, Driver) has a customized portal with relevant tools and features.

## 2. Technology Stack
- **Framework:** Flutter (Cross-platform mobile application development)
- **Programming Language:** Dart (SDK: ^3.7.0)
- **Backend Services:** Firebase
  - **Authentication:** `firebase_auth` (Role-based login)
  - **Database:** `cloud_firestore` (NoSQL Realtime database)
  - **Storage:** `firebase_storage` (Image & Document storage)
- **State Management:** `provider`
- **UI & Aesthetics:** `google_fonts`, `cupertino_icons`, customized gradient themes.
- **Utilities:** `image_picker`, `cached_network_image`, `intl`, `url_launcher`

## 3. User Roles & Features

The application is divided into three primary user modules:

### 👨‍🎓 Student Portal
Designed to provide students with essential transit information and a channel for feedback.
- **Bus Route Information:** View all campus bus routes, timings, and stops.
- **Raise Complaint:** Submit complaints regarding bus services, tracking their resolution status.
- **Secure Authentication:** Easy login and profile management using Firebase Auth.

### 👩‍💼 Admin Portal
A comprehensive dashboard for administrators to oversee the entire transportation fleet and address issues.
- **Complaints Management:** View, track, and manage both driver and customer (student) complaints.
- **Driver Leave Approval:** Review, approve, or reject leave requests submitted by drivers.
- **Bus Rescheduling:** Manage and update bus schedules, routes, and timings dynamically.
- **Bus Parts Inventory Management:** Monitor parts inventory, review maintenance requests, and approve/restock bus parts.

### 👨‍✈️ Driver Portal
Empowers drivers with tools to manage their schedules, vehicles, and on-road requirements.
- **Leave Application:** Request time off and track the status of submitted leave applications.
- **Fuel Stations Integration:** View and locate nearby partner fuel stations.
- **Bus Parts Inventory (Request):** Check available inventory and request new parts for vehicle maintenance.

## 4. Key Components and Project Structure

The `lib/` directory houses the core application logic, categorized logically by feature and user role:

- **Authentication:** `login_page.dart`, `signup_page.dart` (Handles role-based routing).
- **Home Screens:** `admin_home.dart`, `drivers_home.dart`, `students_home.dart` (Role-specific dashboards with distinct color themes and navigation).
- **Complaints System:** `admin_complaint.dart`, `student_complaint.dart`.
- **Inventory System:** `bus_inventory.dart` (Shared component acting differently based on `isAdmin` flag).
- **Leave Management:** `admin_leave_approval.dart`, `driver_leave_status.dart`, `leave_application_form.dart`.
- **Schedule & Routes:** `bus_routes.dart`, `bus_rescheduling.dart`.
- **Fuel Management:** `fuel.dart`, `fuel_location.dart`.

## 5. UI/UX Design Approach
- **Role-based Theming:** Each portal has a distinct visual identity using gradients:
  - **Student:** Blue Gradients (`#4A69BD` to `#1E3799`)
  - **Admin:** Dark Blue Gradients (`#1E3A8A` to `#0F172A`)
  - **Driver:** Slate/Dark Gradients (`#2C3E50` to `#1A2530`)
- **Card-based Navigation:** Services are presented as interactive cards with icons and subtitles.
- **Custom Shapes:** A dynamic `WaveClipper` is used across home screens to create an engaging top-header aesthetic.
- **Typography:** Uses Google Fonts (`Poppins`) for a clean, modern, and readable interface.

## 6. Setup & Installation
1. Ensure the Flutter SDK and Android Studio/VS Code are installed.
2. Clone the repository and navigate into the directory.
3. Run `flutter pub get` to fetch dependencies.
4. Set up a Firebase project and ensure the `google-services.json` (Android) / `GoogleService-Info.plist` (iOS) are properly placed.
5. Run the application using `flutter run`.
