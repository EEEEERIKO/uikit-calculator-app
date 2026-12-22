# ⚡ UIKit Calculator

<div align="center">

### LESS TALK. MORE CALCULATING. 🚀

A simple calculator. Built from scratch. Powered by UIKit.

<br/>

![Swift](https://img.shields.io/badge/Swift-Programming%20Language-F05138?style=for-the-badge&logo=swift&logoColor=white)
![UIKit](https://img.shields.io/badge/UIKit-Framework-0A84FF?style=for-the-badge&logo=apple&logoColor=white)
![Platform](https://img.shields.io/badge/Platform-iOS-000000?style=for-the-badge&logo=apple&logoColor=white)
![Status](https://img.shields.io/badge/Status-Completed-22C55E?style=for-the-badge)

<br/>

**A hands-on journey into the fundamentals of native iOS development.**

</div>

---

## 🕹️ THE PROJECT

Welcome to **UIKit Calculator** — a lightweight iOS calculator designed to explore the fundamentals of UIKit and programmatic interface development.

No SwiftUI. No third-party libraries. Just Swift, UIKit, and the building blocks of a native iOS application.

This project focuses on understanding how UIKit components work together, how user interactions are handled, and how application logic connects to the interface.

Think of it as a small project with a big learning purpose. 💡

## ✨ FEATURES

| Feature | Description |
|---|---|
| 🔢 Number Input | Enter numbers from 0 to 9. |
| ➕ Basic Operations | Addition, subtraction, multiplication and division. |
| 🟰 Instant Results | Calculate results using the equals button. |
| 🧹 Clear Function | Reset the calculator and start again. |
| 🚫 Error Handling | Prevent division by zero. |
| 🎨 Custom UI | Programmatically created buttons and display. |

## 🧰 TECH STACK

**Languages & Frameworks**

- Swift
- UIKit
- Foundation

**UIKit Components**

- `UIViewController` — Main application screen.
- `UIView` — View hierarchy and interface structure.
- `UILabel` — Calculator display.
- `UIButton` — Interactive calculator controls.
- `UIWindow` — Application window configuration.
- `SceneDelegate` — Scene lifecycle management.

**Development Concepts**

- Programmatic UI construction.
- `init(frame:)` initialization.
- Event handling with `addTarget(_:action:for:)`.
- Target-action pattern.
- Basic state management.
- Conditional logic and arithmetic operations.
- Error handling.

## 🏗️ HOW IT WORKS

The application follows a straightforward structure:

```text
UIKitCalculator
│
├── AppDelegate.swift
│
├── SceneDelegate.swift
│
├── ViewController.swift
│   ├── UI Setup
│   ├── Button Creation
│   ├── Number Input
│   ├── Operation Handling
│   ├── Calculation Logic
│   └── Clear Function
│
└── Main.storyboard
```

The interface is constructed programmatically using UIKit components and their `init(frame:)` initializers.

Button interactions are connected through UIKit's target-action mechanism, allowing the main view controller to process user input and update the display.

## 🚀 GETTING STARTED

Want to run it locally? Let's go!

**Requirements**

- macOS
- Xcode
- iOS Simulator or a compatible iOS device

**Installation**

1. Clone the repository:

```bash
git clone https://github.com/EEEEERIKO/UIKitCalculator.git
```

2. Open the project:

```bash
cd UIKitCalculator
open UIKitCalculator.xcodeproj
```

3. Select an iOS Simulator.
4. Press `⌘ + R` to build and run.

That's it. Start calculating! ⚡

## 🧠 WHAT I LEARNED

This project helped reinforce several fundamental concepts of native iOS development:

- Understanding the UIKit application lifecycle.
- Working with `UIWindow`, `UIWindowScene` and `UIViewController`.
- Creating and configuring UI elements programmatically.
- Managing a view hierarchy using `addSubview`.
- Handling user interactions with buttons.
- Separating interface setup from interaction logic.
- Implementing basic arithmetic operations and handling edge cases.

Small projects are often where strong foundations are built.

## 🔮 POSSIBLE FUTURE IMPROVEMENTS

Ideas for taking this project further:

- [ ] Decimal number support.
- [ ] Chained calculations.
- [ ] Improved number formatting.
- [ ] Dark and light appearance refinements.
- [ ] UI animations and interaction feedback.
- [ ] Unit tests for calculation logic.

## 👨‍💻 ABOUT THE DEVELOPER

Built as part of my journey into native iOS development with Swift and UIKit.

I'm continuously exploring software architecture, mobile development, and the craft of building useful digital experiences.

**Learning by building. Improving with every project.**

---

<div align="center">

### ⚡ THANKS FOR STOPPING BY!

If you found this project interesting, feel free to ⭐ the repository.

**Built with Swift. Powered by curiosity. 🍎**

</div>
