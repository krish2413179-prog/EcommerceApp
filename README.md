# 🛍️ Flutter E-commerce App

A feature-rich e-commerce mobile application built with Flutter and Firebase. This app provides a complete user journey from authentication to browsing products and managing a personal profile.



---

## ✨ Features

* **Firebase Authentication:** Secure user sign-up and sign-in using Google Sign-In.
* **Product Catalog:** Browse and view a list of products (functionality can be extended with a product detail screen).
* **Shopping Cart:** Add and manage items in a shopping cart using the Provider state management solution.
* **User Profile Management:**
    * View and edit your display name.
    * Upload and update your profile picture from the device's gallery.
    * Add and update your birth date using a native date picker.
* **Firebase Integration:**
    * **Firestore:** Stores and retrieves user profile information like birth dates.
    * **Firebase Storage:** Hosts user-uploaded profile pictures.
    * **Firebase Auth:** Manages user authentication state.

---

## 🛠️ Tech Stack & Packages

* **Framework:** [Flutter](https://flutter.dev/)
* **Backend & Database:** [Firebase](https://firebase.google.com/)
    * `firebase_auth`: For handling user authentication.
    * `cloud_firestore`: For storing additional user data.
    * `firebase_storage`: For storing user-uploaded images.
    * `google_sign_in`: To implement Google Sign-In.
* **State Management:** [Provider](https://pub.dev/packages/provider)
* **Image Handling:** [image_picker](https://pub.dev/packages/image_picker)
* **Date Formatting:** [intl](https://pub.dev/packages/intl)

---
