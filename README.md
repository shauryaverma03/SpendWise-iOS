
<div align="center">

# 💳 SpendWise

### Personal Finance & Expense Tracker for iOS

**Take control of your money, track expenses, and build better financial habits.**

![Swift](https://img.shields.io/badge/Swift-F05138?style=for-the-badge&logo=swift&logoColor=white)
![iOS](https://img.shields.io/badge/iOS-000000?style=for-the-badge&logo=apple&logoColor=white)
![UIKit](https://img.shields.io/badge/UIKit-007AFF?style=for-the-badge)
![Xcode](https://img.shields.io/badge/Xcode-147EFB?style=for-the-badge&logo=xcode&logoColor=white)
![Architecture](https://img.shields.io/badge/Architecture-MVVM-7C6BFF?style=for-the-badge)
![Storyboard](https://img.shields.io/badge/Storyboard-Auto_Layout-orange?style=for-the-badge)

<img src="screenshots/banner.png" alt="SpendWise Application Banner" width="100%">

</div>

---

## 📖 About the Project

SpendWise is a native iOS personal finance and expense tracking application developed using Swift, UIKit, and Storyboard.

The application provides a simple and visually intuitive interface for viewing income, expenses, transaction history, and spending patterns. It brings essential financial information together in one place through an interactive dashboard and category-based analytics.

The project demonstrates practical implementation of iOS development concepts, including Storyboard-based UI development, Auto Layout, navigation controllers, tab bar controllers, custom table view cells, data visualization, and the MVVM architectural pattern.

SpendWise was developed as an academic iOS development project with a focus on usability, modularity, and native mobile application development.

---

## 🎯 Project Objectives

- Develop a native iOS application using Swift and UIKit.
- Design responsive interfaces using Storyboard and Auto Layout.
- Implement navigation between multiple view controllers.
- Display financial summaries and transaction history.
- Visualize category-wise spending through a custom donut chart.
- Implement reusable UI components.
- Apply the MVVM architecture to separate presentation and data logic.
- Provide a consistent and user-friendly mobile experience.

---

## ✨ Features

### 🚀 Onboarding

- Dedicated welcome screen.
- SpendWise branding and financial illustrations.
- Get Started button.
- Navigation to login and registration screens.

### 🔐 Login and Registration

- Email and password input fields.
- User registration interface.
- Full name, email, password, and confirm password fields.
- Navigation between login and registration screens.
- Password recovery interface.

> Authentication screens are part of the current prototype. Production-level authentication and backend integration are planned for future development.

### 🏠 Financial Dashboard

- Total available balance.
- Income and expense summaries.
- Recent transaction overview.
- Quick action interfaces for adding income and expenses.
- Reports shortcut.
- Clean card-based financial interface.

### 📋 Transaction History

- Transaction list using UITableView.
- Custom reusable transaction cells.
- Income and expense categorization.
- All, Income, and Expenses filter options.
- Category-specific transaction icons.
- Color-coded transaction amounts.
- Transaction date and time display.
- Monthly financial summary.

### 📊 Spending Analytics

- Total expense overview.
- Expense-to-income percentage.
- Month, Quarter, and Year selection interface.
- Custom donut chart visualization.
- Category-wise spending breakdown.
- Color-coded spending categories.
- Financial insights presented through visual components.

### 👤 User Profile

- User avatar.
- Username and email display.
- Account settings interface.
- Edit Profile option.
- Notifications option.
- Currency preference option.
- Logout navigation to the welcome screen.

### 🧭 Application Navigation

- UINavigationController-based navigation.
- UITabBarController for primary application screens.
- Storyboard segues for screen transitions.
- Four main navigation tabs:
  - Home
  - History
  - Analytics
  - Profile

---

## 📱 Application Screenshots

### Onboarding & Authentication

<table>
  <tr>
    <th>Welcome Screen</th>
    <th>Login Screen</th>
    <th>Sign Up Screen</th>
  </tr>
  <tr>
    <td align="center">
      <img src="screenshots/welcome-screen.png" alt="Welcome Screen" width="250">
    </td>
    <td align="center">
      <img src="screenshots/login-screen.png" alt="Login Screen" width="250">
    </td>
    <td align="center">
      <img src="screenshots/signup-screen.png" alt="Sign Up Screen" width="250">
    </td>
  </tr>
</table>

### Dashboard & Financial Management

<table>
  <tr>
    <th>Home Dashboard</th>
    <th>Transaction History</th>
    <th>Spending Analytics</th>
  </tr>
  <tr>
    <td align="center">
      <img src="screenshots/dashboard-screen.png" alt="Dashboard Screen" width="250">
    </td>
    <td align="center">
      <img src="screenshots/history-screen.png" alt="Transaction History" width="250">
    </td>
    <td align="center">
      <img src="screenshots/analytics-screen.png" alt="Analytics Screen" width="250">
    </td>
  </tr>
</table>

### User Profile & Account Settings

<div align="center">

<img src="screenshots/profile-screen.png" alt="Profile Screen" width="270">

<p><b>Profile, Account Settings and Logout</b></p>

</div>

---

## 🛠️ Technology Stack

| Technology | Purpose |
|------------|---------|
| Swift | Primary programming language |
| UIKit | Native iOS user interface development |
| Xcode | Integrated development environment |
| Storyboard | Visual interface design and navigation |
| Auto Layout | Responsive UI and constraint management |
| MVVM | Separation of presentation and data logic |
| UITableView | Transaction history display |
| UITableViewCell | Custom reusable transaction cells |
| UIStackView | Structured and flexible UI layouts |
| UITabBarController | Main application navigation |
| UINavigationController | Screen navigation management |
| UISegmentedControl | Filter and period selection interfaces |
| UIView | Custom cards and visual components |
| SF Symbols | Native system icons |
| Asset Catalog | Application images and visual assets |
| Git & GitHub | Version control and source code management |

---

## 🏗️ Application Architecture

SpendWise follows the Model-View-ViewModel (MVVM) architectural pattern in its transaction history and analytics modules.

This approach separates financial data, presentation logic, and user interface components, making the application easier to maintain and extend.

```mermaid
flowchart TD
    A[User Interaction] --> B[View / Storyboard]
    B --> C[View Controller]
    C --> D[ViewModel]
    D --> E[Model]
    E --> D
    D --> C
    C --> B
```

### Model

The Model represents the application's financial data and transaction information.

**Example:**

- Transaction.swift
- Transaction category
- Transaction amount
- Transaction date
- Income and expense information

### View

The View represents the visual interface displayed to the user.

**Components include:**

- Main.storyboard
- UILabel
- UIButton
- UITextField
- UIImageView
- UITableView
- UIStackView
- UISegmentedControl
- Custom financial cards
- DonutChartView

### ViewModel

The ViewModel manages presentation-related data and financial calculations.

**Files include:**

- HistoryViewModel.swift
- AnalyticsViewModel.swift

**Responsibilities include:**

- Preparing transaction data.
- Managing transaction filtering.
- Preparing financial summaries.
- Organizing category-wise spending information.
- Providing data for analytics visualization.

### View Controller

View controllers connect the Storyboard interface with application logic and manage user interactions.

**Files include:**

- ViewController.swift
- HistoryViewController.swift
- AnalyticsViewController.swift
- ProfileViewController.swift

---

## 🔄 Application Navigation Flow

```mermaid
flowchart TD
    A[Launch Application] --> B[Welcome Screen]
    B --> C[Login Screen]
    B --> D[Sign Up Screen]

    C --> E[Main Tab Bar Controller]
    D --> E

    E --> F[Home Dashboard]
    E --> G[Transaction History]
    E --> H[Spending Analytics]
    E --> I[User Profile]

    I --> J[Logout]
    J --> B
```

---

## 🧩 Storyboard Architecture

The application interface is designed using Xcode Interface Builder and Storyboard.

Storyboard manages the application's view controllers, navigation relationships, UI components, and screen transitions.

<div align="center">

<img src="screenshots/storyboard-architecture.png" alt="SpendWise Storyboard Architecture" width="100%">

<p><b>Complete Storyboard and View Controller Navigation Structure</b></p>

</div>

### View Controllers

| Screen | Responsibility |
|--------|----------------|
| Welcome | Application introduction and onboarding |
| Login | Login interface |
| Sign Up | User registration interface |
| Dashboard | Financial overview and recent transactions |
| History | Transaction list and filtering |
| Analytics | Expense visualization and spending breakdown |
| Profile | User information, settings, and logout |

The application contains seven primary screens, supported by navigation and tab bar controllers.

---

## 📂 Project Structure

```text
SpendWise/
│
├── practice.xcodeproj/
│
├── practice/
│   ├── AppDelegate.swift
│   ├── SceneDelegate.swift
│   ├── ViewController.swift
│   │
│   ├── HistoryViewController.swift
│   ├── HistoryViewModel.swift
│   │
│   ├── AnalyticsViewController.swift
│   ├── AnalyticsViewModel.swift
│   │
│   ├── ProfileViewController.swift
│   │
│   ├── Transaction.swift
│   ├── TransactionCell.swift
│   ├── DonutChartView.swift
│   │
│   ├── Info.plist
│   ├── Assets.xcassets/
│   │
│   └── Base.lproj/
│       ├── Main.storyboard
│       └── LaunchScreen.storyboard
│
├── screenshots/
│   ├── banner.png
│   ├── welcome-screen.png
│   ├── login-screen.png
│   ├── signup-screen.png
│   ├── dashboard-screen.png
│   ├── history-screen.png
│   ├── analytics-screen.png
│   ├── profile-screen.png
│   └── storyboard-architecture.png
│
├── docs/
│   └── SpendWise_Final_Project_Report.pdf
│
├── .gitignore
└── README.md
```

---

## 📊 Sample Financial Data

The application uses demonstration financial data to showcase its dashboard, transaction history, and analytics capabilities.

### Financial Overview

| Financial Metric | Amount |
|------------------|-------:|
| Total Income | ₹35,000 |
| Total Expenses | ₹10,500 |
| Available Balance | ₹24,500 |
| Expense-to-Income Ratio | 30% |

### Category-wise Expenses

| Category | Amount | Percentage |
|----------|-------:|-----------:|
| Rent | ₹7,200 | 68.57% |
| Shopping | ₹2,500 | 23.81% |
| Food & Dining | ₹450 | 4.29% |
| Transport | ₹350 | 3.33% |
| **Total** | **₹10,500** | **100%** |

### Financial Calculations

**Available Balance**

```text
Available Balance = Total Income - Total Expenses

₹35,000 - ₹10,500 = ₹24,500
```

**Expense-to-Income Percentage**

```text
Expense Percentage = (Total Expenses / Total Income) × 100

(10,500 / 35,000) × 100 = 30%
```

**Category-wise Spending Percentage**

```text
Category Percentage = (Category Expense / Total Expenses) × 100
```

---

## 📈 Custom Donut Chart

SpendWise includes a custom donut chart component for visualizing category-wise expenses.

The chart presents financial information in a visual format that allows users to understand how their spending is distributed across different categories.

### Chart Features

- Category-specific colors.
- Proportional spending segments.
- Total expense display at the center.
- Spending category legend.
- Reusable custom UIView component.

### Chart Color Scheme

| Category | Color |
|----------|-------|
| Rent | 🟣 Purple |
| Shopping | 🟠 Orange |
| Food & Dining | 🟢 Green |
| Transport | 🔵 Blue |

The custom chart component is implemented in `DonutChartView.swift`.

---

## 🎨 UI/UX Design

SpendWise uses a modern, minimal, card-based design inspired by contemporary financial applications.

### Design Principles

- Consistent visual hierarchy.
- Minimal and intuitive interfaces.
- Rounded financial cards.
- Clear typography.
- Native iOS navigation patterns.
- Color-coded financial information.
- Reusable visual components.
- Constraint-based responsive layouts.

### Application Color Palette

| Color | Usage |
|-------|-------|
| Purple | Primary branding and financial cards |
| Dark Navy | Headings and primary text |
| Light Gray | Application background |
| White | Cards and input fields |
| Green | Income and positive transactions |
| Red | Expenses and logout |
| Orange | Expense category icons |
| Blue | Navigation and chart elements |

---

## 🧠 iOS Development Concepts Implemented

This project demonstrates the practical implementation of the following iOS development concepts:

- Swift programming fundamentals
- Object-oriented programming
- UIKit framework
- UIViewController lifecycle
- viewDidLoad()
- Storyboard and Interface Builder
- IBOutlet connections
- Storyboard segues
- Auto Layout constraints
- Safe Area Layout Guide
- UIStackView
- UIScrollView
- UINavigationController
- UITabBarController
- UITableView
- UITableViewDataSource
- UITableViewDelegate
- Custom UITableViewCell
- Cell reuse
- UISegmentedControl
- Custom UIView components
- Financial data modeling
- MVVM architecture
- Data filtering
- Data visualization
- Asset management
- Programmatic UI customization
- Git version control

---

## ⚙️ Getting Started

### Prerequisites

Before running the application, ensure that you have:

- A Mac running macOS.
- Xcode installed.
- Swift development environment.
- An available iOS Simulator.
- Git installed.

### Step 1: Clone the Repository

```bash
git clone https://github.com/shauryaverma03/SpendWise.git
```

### Step 2: Navigate to the Project

```bash
cd SpendWise
```

### Step 3: Open the Xcode Project

```bash
open practice.xcodeproj
```

Alternatively, open Xcode and select the `practice.xcodeproj` file manually.

### Step 4: Select an iOS Simulator

Select an available iPhone simulator from the Xcode toolbar.

### Step 5: Build and Run

Press:

```text
Command + R
```

Alternatively, click the Run button in Xcode.

The application will launch in the selected iOS Simulator.

---

## 📲 How to Use

1. Launch the SpendWise application.
2. Select Get Started or Log in.
3. Navigate through the login or registration interface.
4. Open the financial dashboard.
5. View the available balance, income, and expenses.
6. Navigate to the History tab to explore transactions.
7. Use the transaction filter options.
8. Open the Analytics tab to view spending breakdowns.
9. Navigate to the Profile tab to view account settings.
10. Select Logout to return to the welcome screen.

---

## 🧪 Testing and Validation

The application can be tested using the Xcode iOS Simulator.

### Testing Checklist

| Test Case | Expected Behavior |
|-----------|-------------------|
| Application launch | Welcome screen appears |
| Get Started button | Registration screen opens |
| Login navigation | Login screen opens |
| Registration navigation | Sign-up screen opens |
| Tab bar navigation | Selected screen appears |
| Dashboard display | Financial summary is visible |
| Transaction history | Transaction cells are displayed |
| Transaction filtering | Relevant transaction types appear |
| Analytics display | Donut chart and spending categories appear |
| Profile display | User information and settings are visible |
| Logout navigation | Welcome screen opens |
| Auto Layout | UI components remain correctly positioned |
| Text field input | Entered text remains visible |

---

## 📌 Current Project Status

SpendWise is an academic iOS application prototype focused on demonstrating native iOS development, financial interfaces, navigation, and data visualization.

### Implemented Components

- [x] Welcome screen
- [x] Login interface
- [x] Registration interface
- [x] Financial dashboard
- [x] Transaction history
- [x] Custom transaction cells
- [x] Transaction filtering
- [x] Analytics screen
- [x] Custom donut chart
- [x] Category-wise spending breakdown
- [x] Profile screen
- [x] Tab bar navigation
- [x] Storyboard navigation
- [x] Logout navigation
- [x] MVVM-based history and analytics modules
- [x] Auto Layout constraints
- [x] Project documentation

### Current Limitations

- The application currently uses demonstration financial data.
- Production-level user authentication is not integrated.
- Account settings are primarily interface components.
- Persistent financial data storage is not implemented.
- Quick action interfaces require further functional integration.
- Real-time bank account synchronization is not available.
- Logout navigation does not represent server-side session termination.

---

## 🚀 Future Enhancements

The following features can be implemented to extend SpendWise into a more comprehensive personal finance application:

- [ ] Firebase Authentication or secure backend authentication
- [ ] User registration and login validation
- [ ] Secure session management
- [ ] Functional password recovery
- [ ] Core Data or SwiftData integration
- [ ] Add, edit, and delete transactions
- [ ] Shared financial data across all screens
- [ ] Dynamic monthly, quarterly, and yearly analytics
- [ ] Custom expense categories
- [ ] Budget creation and monitoring
- [ ] Savings goals
- [ ] Recurring expense tracking
- [ ] Financial reminders and notifications
- [ ] Functional profile editing
- [ ] Multiple currency support
- [ ] PDF and CSV financial report export
- [ ] Face ID and Touch ID authentication
- [ ] Dark mode support
- [ ] Cloud synchronization
- [ ] Automated unit and UI testing
- [ ] AI-powered spending insights

---

## 📚 Project Documentation

The final project report contains information about the application, objectives, methodology, technology stack, architecture, implementation, screenshots, and future scope.

<div align="center">

[![Project Report](https://img.shields.io/badge/Download-Final_Project_Report-red?style=for-the-badge&logo=adobeacrobatreader&logoColor=white)](docs/SpendWise_Final_Project_Report.pdf)

</div>

| Document | Details |
|----------|---------|
| Project Title | SpendWise – Personal Finance & Expense Tracker |
| Project Type | Academic iOS Development Project |
| Development Platform | iOS |
| Programming Language | Swift |
| UI Framework | UIKit |
| Architecture | MVVM |
| Interface Design | Storyboard |
| Report Date | 27 November 2026 |

---

## 🎓 Learning Outcomes

Through the development of SpendWise, I gained practical experience in:

- Building native iOS applications using Swift and UIKit.
- Designing interfaces using Xcode Storyboard.
- Creating and managing Auto Layout constraints.
- Connecting Storyboard components with Swift code.
- Managing navigation between multiple view controllers.
- Implementing tab bar-based application navigation.
- Developing reusable custom table view cells.
- Modeling and presenting financial transaction data.
- Applying the MVVM architectural pattern.
- Creating custom data visualization components.
- Debugging layout and application behavior.
- Managing source code using Git and GitHub.
- Preparing technical project documentation.

---

## 👨‍💻 Developer

<div align="center">

### Shaurya Verma

**Software Developer | iOS Development | Full Stack Development**

Passionate about building practical software solutions, exploring modern technologies, and developing user-focused applications.

[![GitHub](https://img.shields.io/badge/GitHub-shauryaverma03-181717?style=for-the-badge&logo=github)](https://github.com/shauryaverma03)

</div>

---

## 🤝 Contributions

Suggestions, feedback, and improvements are welcome.

To contribute:

1. Fork the repository.
2. Create a feature branch.
3. Implement your changes.
4. Commit your changes.
5. Push the branch.
6. Open a pull request.

---

## 🙏 Acknowledgements

- Apple Developer Documentation
- Swift Programming Language
- UIKit Framework
- Xcode and Interface Builder
- Apple SF Symbols
- Faculty members and academic mentors

---

## ⚠️ Disclaimer

SpendWise is developed for academic and educational purposes.

The financial information displayed in the application is demonstration data. The application is not connected to real bank accounts and does not provide professional financial advice.

---

<div align="center">

### 💜 SpendWise

**Track Smarter. Spend Better. Save More.**

Developed by **Shaurya Verma**

⭐ If you find this project useful, consider starring the repository.

</div>
