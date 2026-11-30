
<div align="center">

  <img src="images/banner.png" alt="SpendWise Banner" width="100%"/>

  # 💳 SpendWise

  ### Track Expenses · Manage Income · Build Better Financial Habits

  ![Swift](https://img.shields.io/badge/Swift-F05138?style=for-the-badge&logo=swift&logoColor=white)
  ![iOS](https://img.shields.io/badge/iOS-000000?style=for-the-badge&logo=apple&logoColor=white)
  ![UIKit](https://img.shields.io/badge/UIKit-147EFB?style=for-the-badge&logo=apple&logoColor=white)
  ![Xcode](https://img.shields.io/badge/Xcode-1575F9?style=for-the-badge&logo=xcode&logoColor=white)
  ![Status](https://img.shields.io/badge/Status-In%20Development-orange?style=for-the-badge)

  A native iOS personal finance management application designed to simplify everyday financial management through a clean and intuitive user interface.

</div>

---

## 📖 Overview

**SpendWise** is a native iOS application designed to help users manage their personal finances, track daily expenses, monitor income, and develop better financial habits.

The application is being developed using Swift, UIKit, Storyboard, and Auto Layout, with a focus on intuitive navigation, consistent design, reusable UI components, and responsive layouts.

SpendWise aims to provide a centralized platform where users can understand their financial activities and make more informed spending decisions.

> 🚧 This project is currently under active development. The core user interface and navigation structure have been implemented, while authentication, transaction management, data persistence, and analytics are planned for future releases.

---

## 🎨 Product Design Concept

<div align="center">
  <img src="images/app-preview.png" alt="SpendWise Product Design Concept" width="100%"/>
</div>

*Promotional design concept illustrating the intended application experience. Some screens and features shown are planned for future development.*

---

## 📱 Application Screenshots

### Welcome & Authentication

<div align="center">
  <table>
    <tr>
      <td align="center"><b>Welcome Screen</b></td>
      <td align="center"><b>Login Screen</b></td>
      <td align="center"><b>Sign Up Screen</b></td>
    </tr>
    <tr>
      <td><img src="images/welcome-screen.png" width="250" alt="Welcome Screen"/></td>
      <td><img src="images/login-screen.png" width="250" alt="Login Screen"/></td>
      <td><img src="images/signup-screen.png" width="250" alt="Sign Up Screen"/></td>
    </tr>
  </table>
</div>

### Home Dashboard

<div align="center">
  <img src="images/dashboard-screen.png" width="300" alt="SpendWise Dashboard"/>
</div>

The dashboard is designed to provide a centralized overview of financial activities, including:

- Total available balance
- Income overview
- Expense overview
- Quick action cards
- Recent transactions section
- Bottom tab navigation

The current dashboard displays demonstration data.

---

## ✨ Features

### Implemented UI Features

- Modern onboarding screen
- Login interface
- Account registration interface
- Email and password input fields
- Financial overview dashboard
- Income and expense summary cards
- Quick action cards
- Recent transactions section layout
- Tab bar navigation
- Custom icons using SF Symbols
- Storyboard-based screen navigation
- Consistent purple-themed visual design

### Planned Functional Features

- User authentication
- Add, edit, and delete expenses
- Income management
- Transaction categorization
- Automatic balance calculation
- Transaction history and filtering
- Financial reports and analytics
- Monthly budget management
- Local data persistence
- Profile management
- Spending notifications
- Dark mode support

---

## 🛠️ Technology Stack

| Technology | Purpose |
|------------|---------|
| Swift | Primary programming language |
| UIKit | Native iOS user interface development |
| Xcode | Development and debugging environment |
| Storyboard | Visual interface development |
| Auto Layout | Adaptive screen layouts |
| SF Symbols | Native Apple iconography |
| UINavigationController | Screen navigation |
| UITabBarController | Main application navigation |
| UIStackView | Structured UI component arrangement |
| Git & GitHub | Version control and source code management |

---

## 🏗️ Application Architecture

SpendWise currently follows a storyboard-based UIKit structure, using view controllers, navigation controllers, and tab bar controllers to organize application screens.

### Application Navigation Flow

```mermaid
flowchart TD
    A[Launch Screen] --> B[Welcome Screen]
    B --> C[Login Screen]
    B --> D[Sign Up Screen]
    C --> E[Tab Bar Controller]
    D --> E
    E --> F[Home Dashboard]
    E --> G[Transaction History]
    E --> H[Analytics]
    E --> I[Profile]
    F -. Planned .-> J[Add Expense]
    F -. Planned .-> K[Add Income]
    F -. Planned .-> L[Financial Reports]
```

The History, Analytics, and Profile tabs are part of the intended application structure, with their functionality still under development.

---

## 🧩 Storyboard Architecture

<div align="center">
  <img src="images/storyboard-architecture.png" width="100%" alt="Xcode Storyboard Architecture"/>
</div>

The application uses Xcode Storyboard to manage:

- View controller relationships
- Screen transitions
- Navigation hierarchy
- Tab bar controller relationships
- Interface components
- Auto Layout constraints

---

## 💻 Development Preview

<div align="center">
  <img src="images/development-preview.png" width="100%" alt="SpendWise Development in Xcode"/>
</div>

The user interface is developed using Xcode Interface Builder with UIKit components, custom views, stack views, labels, buttons, image views, and layout constraints.

---

## 📂 Project Structure

```text
SpendWise-iOS/
│
├── practice.xcodeproj/
│
├── practice/
│   ├── AppDelegate.swift
│   ├── SceneDelegate.swift
│   ├── ViewController.swift
│   ├── Assets.xcassets/
│   ├── Main.storyboard
│   ├── LaunchScreen.storyboard
│   └── Info.plist
│
├── images/
│   ├── banner.png
│   ├── app-preview.png
│   ├── welcome-screen.png
│   ├── login-screen.png
│   ├── signup-screen.png
│   ├── dashboard-screen.png
│   ├── development-preview.png
│   └── storyboard-architecture.png
│
├── .gitignore
└── README.md
```

Storyboard files may be located inside the `Base.lproj` directory depending on the Xcode project configuration.

---

## 🎨 UI Design Principles

SpendWise focuses on creating a simple and visually consistent financial management experience.

| Design Element | Description |
|----------------|-------------|
| Primary Color | Purple-inspired financial theme |
| Background | Minimal light background |
| Typography | Native iOS system fonts |
| Components | Rounded cards and buttons |
| Icons | SF Symbols and custom illustrations |
| Navigation | Native iOS navigation patterns |
| Layout | Stack views and Auto Layout constraints |

---

## 🚀 Getting Started

### Prerequisites

- macOS
- Xcode
- Swift
- iOS Simulator or compatible iPhone
- Git

### 1. Clone the Repository

```bash
git clone https://github.com/shauryaverma03/SpendWise-iOS.git
```

### 2. Navigate to the Project

```bash
cd SpendWise-iOS
```

### 3. Open in Xcode

```bash
open practice.xcodeproj
```

### 4. Run the Application

1. Open the project in Xcode.
2. Select an available iPhone simulator.
3. Select the application target.
4. Press `Command + R` to build and run.
5. Explore the application interface.

For physical device testing, configure the signing team under Signing & Capabilities.

---

## 🗺️ Development Roadmap

### Phase 1 — UI & Navigation

- [x] Project initialization
- [x] Welcome screen
- [x] Login screen UI
- [x] Sign up screen UI
- [x] Dashboard UI
- [x] Balance summary card
- [x] Quick action cards
- [x] Tab bar navigation
- [x] Recent transactions container
- [ ] Complete transaction row components
- [ ] Resolve remaining Auto Layout warnings
- [ ] Test layouts across different iPhone sizes

### Phase 2 — Transaction Management

- [ ] Add expense functionality
- [ ] Add income functionality
- [ ] Transaction data model
- [ ] Transaction history
- [ ] Edit and delete transactions
- [ ] Automatic balance calculation
- [ ] Transaction categories

### Phase 3 — Authentication & Data Storage

- [ ] User authentication
- [ ] Input validation
- [ ] Password reset functionality
- [ ] Secure session management
- [ ] Local data persistence
- [ ] Evaluate cloud synchronization

### Phase 4 — Analytics & Budgeting

- [ ] Spending visualization
- [ ] Category-wise expense reports
- [ ] Monthly financial summaries
- [ ] Budget management
- [ ] Financial insights
- [ ] Report export

### Phase 5 — Production Readiness

- [ ] Dark mode
- [ ] Accessibility improvements
- [ ] Unit testing
- [ ] UI testing
- [ ] Performance optimization
- [ ] Security review
- [ ] App Store deployment

---

## 🔐 Security Considerations

Future implementations will focus on:

- Secure authentication
- Keychain-based credential and token storage
- Input validation
- Protection of sensitive financial information
- Secure network communication
- Responsible handling of user data

The current version is a UI prototype and should not be used to store sensitive financial information.

---

## 📚 Learning Objectives

This project demonstrates practical experience with:

- Native iOS application development
- Swift programming
- UIKit interface development
- Storyboard-based navigation
- Auto Layout and responsive design
- View controller relationships
- UIStackView and reusable interface components
- Xcode debugging
- Git-based version control
- Mobile application design

---

## 🤝 Contributing

Suggestions, feedback, and improvements are welcome.

1. Fork the repository.
2. Create a feature branch.

```bash
git checkout -b feature/your-feature
```

3. Commit your changes.

```bash
git commit -m "Add new feature"
```

4. Push your branch.

```bash
git push origin feature/your-feature
```

5. Open a pull request.

---

## 📌 Project Status

![Development](https://img.shields.io/badge/Development-Active-success?style=flat-square)
![UI](https://img.shields.io/badge/UI-In%20Progress-blue?style=flat-square)
![Platform](https://img.shields.io/badge/Platform-iOS-black?style=flat-square)

SpendWise is an ongoing personal project focused on learning native iOS development and building a functional personal finance management application.

---

## 👨‍💻 Developer

<div align="center">

### Shaurya Verma

Software Developer | Full Stack Development | iOS Development | Cloud & DevOps

<a href="https://github.com/shauryaverma03">
  <img src="https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white"/>
</a>

</div>

---

<div align="center">

### 💜 Spend smarter. Save better. Live wiser.

If you find this project interesting, consider giving the repository a ⭐.

**Built with Swift & UIKit**

</div>
