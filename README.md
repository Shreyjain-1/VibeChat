# 💬 VibeChat — Authenticated Group Chat App

**VibeChat** is a modern group chat application built with **Flutter** and **Firebase** where conversations are accessible only to authenticated users.
The project was developed to explore Firebase Authentication, Firestore, and cloud storage while implementing a clean and responsive chat experience.

---

## ❓ Problem Statement

Modern chat applications require secure authentication and real-time communication backed by scalable cloud infrastructure.
VibeChat was built to explore how Firebase services can be combined to create a secure, responsive, and production-style group messaging platform.

---

## ✨ Key Highlights

* 🔐 Secure user authentication (Email/Password)
* 💬 Real-time group chat experience
* ☁️ Cloud-based message storage using Firebase Firestore
* 🖼️ Profile image upload with Firebase Storage
* ⚡ Smooth and minimal Flutter UI
* 📱 Responsive design for seamless messaging

---

## 🛠 Tech Stack

* **Framework:** Flutter
* **Backend:** Firebase
* **Authentication:** Firebase Auth
* **Database:** Cloud Firestore
* **Storage:** Firebase Storage
* **State Management:** setState (update if using Provider/Riverpod)
* **IDE:** VS Code / Android Studio

---

## 📸 Screenshots

<table>
  <tr>
    <td align="center">
      <img width="282" height="548" alt="Screenshot 2026-02-23 225641" src="https://github.com/user-attachments/assets/adb60277-76a9-45b9-a9c1-6e197731cb56" /><br/>
      <b>Login Screen</b>
    </td>


<td width="40"></td>

<td align="center">
  <img width="278" height="551" alt="Screenshot 2026-02-23 225659" src="https://github.com/user-attachments/assets/35ccd30a-8de0-42a1-9b58-d42c99a0b8c1" /><br/>
  <b>Signup Screen</b>
</td>

<td width="40"></td>

<td align="center">
  <img width="277" height="545" alt="Screenshot 2026-02-23 225732" src="https://github.com/user-attachments/assets/98a47acc-c024-47f0-b3b9-4dc303fe83a0" /><br/>
  <b>Group Chat Screen</b>
</td>

  </tr>
</table>

---

## ⚙️ Engineering Decisions

* **Firebase Auth** for secure and simple authentication flow
* **Cloud Firestore** for real-time scalable messaging
* **Firebase Storage** to manage user profile images efficiently
* **Flutter** for building a responsive cross-platform UI

---

## 🧩 Challenges & Learnings

* Managing real-time message streams without excessive rebuilds
* Handling authentication persistence across app sessions
* Structuring Firestore collections for chat scalability
* Integrating Firebase Storage with chat profile management

---

## 🏗 How It Works

1. Users authenticate using Firebase Authentication
2. Profile images are uploaded and stored in Firebase Storage
3. Messages are stored in Cloud Firestore
4. Firestore real-time listeners update chat UI instantly
5. Only authenticated users can read and send messages

---

## 📂 Project Structure

```
lib/
│
├── screens/        # UI screens (Auth, Chat)
├── widgets/        # Reusable UI components
├── models/         # Data models
├── services/       # Firebase logic
└── main.dart       # Entry point
```

---

## ⚙️ Installation & Setup

### 1️⃣ Clone the repo

```bash
git clone https://github.com/Shreyjain-1/VibeChat.git
```

### 2️⃣ Firebase Setup

* Create a Firebase project
* Enable **Authentication (Email/Password)**
* Enable **Cloud Firestore**
* Enable **Firebase Storage**
* Add `google-services.json`

### 3️⃣ Run the project

```bash
flutter pub get
flutter run
```

---

## 🎯 Purpose of the Project

This project was built to:

* Understand Firebase backend services
* Implement secure authentication flows
* Learn real-time database integration
* Work with cloud storage for user profile images
* Build a production-style chat application

---

## 🚀 Future Improvements

* Group management (create multiple rooms)
* Message reactions & replies
* Push notifications
* Read receipts
* Dark mode

---

## 👨‍💻 Author

**Shrey Jain**

* GitHub: https://github.com/Shreyjain-1

---

⭐ If you like this project, consider giving it a star!
