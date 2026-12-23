# SpendSense – Expense Tracker App

## About the Project

SpendSense is a simple and user-friendly expense tracker application developed using SwiftUI in Xcode.

The application helps users manage their monthly budget, record daily expenses, categorize spending, and monitor their remaining balance.

## Features

- **Monthly Budget:** Set and manage a monthly budget.
- **Add Expense:** Add expenses by entering a name and amount.
- **Expense Categories:** Choose from Food, Travel, Shopping, Education, and Other.
- **Total Spent:** Automatically calculates total expenses.
- **Remaining Budget:** Displays the remaining budget after deducting expenses.
- **Delete Expense:** Remove unwanted expenses using the trash icon.
- **Dynamic Updates:** Automatically updates the total and remaining budget when expenses are added or deleted.

## Technologies Used

- Swift
- SwiftUI
- Xcode
- Figma (UI Design)

## Application Screens

The application contains the following sections:

1. App Header – SpendSense
2. Monthly Budget
3. Add New Expense
4. Category Selection
5. Recent Expenses
6. Delete Expense Option

## How to Run the Project

1. Download or clone this repository.
2. Open the `expense/ContentView.swift` file in Xcode.
3. Select an iOS Simulator.
4. Click the Run button.
5. Start adding and managing your expenses.

## Project Structure

```text
SpendSense/
│
├── ContentView.swift
├── SpendSenseApp.swift
├── Assets.xcassets/
├── SpendSense.xcodeproj/
└── README.md
```

## Expense Calculation

**Total Spent**

Total Spent = Sum of All Expenses

**Remaining Budget**

Remaining Budget = Monthly Budget - Total Spent

## Future Enhancements

- Save expenses permanently using SwiftData.
- Add expense history.
- Add monthly spending charts.
- Add expense editing functionality.
- Add dark mode.
- Add expense search and filtering.

## Developer

Developed as a SwiftUI learning project.

## License

This project is created for educational purposes.
