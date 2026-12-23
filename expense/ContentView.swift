import SwiftUI

struct Expense: Identifiable {
    let id = UUID()
    var name: String
    var amount: Double
    var category: String
}

struct ContentView: View {

    @State private var expenses: [Expense] = []

    @State private var expenseName = ""
    @State private var expenseAmount = ""
    @State private var category = "Food"

    @State private var budget = "00.00"

    var total: Double {
        var sum = 0.0

        for expense in expenses {
            sum = sum + expense.amount
        }

        return sum
    }

    var remaining: Double {
        return (Double(budget) ?? 0) - total
    }

    var body: some View {

        NavigationView {
            VStack(spacing: 15) {

                Text("SpendSense")
                    .font(.largeTitle)
                    .bold()
                    .foregroundColor(.blue)

                // Budget Section
                VStack {
                    Text("Monthly Budget")
                        .font(.headline)

                    TextField("Enter Budget", text: $budget)
                        .keyboardType(.decimalPad)
                        .textFieldStyle(RoundedBorderTextFieldStyle())

                    Text("Total Spent: ₹\(total, specifier: "%.2f")")
                        .foregroundColor(.red)

                    Text("Remaining: ₹\(remaining, specifier: "%.2f")")
                        .foregroundColor(remaining < 0 ? .red : .green)
                        .bold()
                }
                .padding()
                .background(Color.blue.opacity(0.1))
                .cornerRadius(12)

                // Add Expense Section
                VStack(spacing: 10) {

                    Text("Add New Expense")
                        .font(.headline)

                    TextField("Expense Name", text: $expenseName)
                        .textFieldStyle(RoundedBorderTextFieldStyle())

                    TextField("Amount", text: $expenseAmount)
                        .keyboardType(.decimalPad)
                        .textFieldStyle(RoundedBorderTextFieldStyle())

                    Picker("Category", selection: $category) {
                        Text("Food").tag("Food")
                        Text("Travel").tag("Travel")
                        Text("Shopping").tag("Shopping")
                        Text("Education").tag("Education")
                        Text("Other").tag("Other")
                    }
                    .pickerStyle(MenuPickerStyle())

                    Button(action: {

                        if expenseName != "" &&
                           expenseAmount != "" &&
                           (Double(expenseAmount) ?? 0) > 0 {

                            let newExpense = Expense(
                                name: expenseName,
                                amount: Double(expenseAmount) ?? 0,
                                category: category
                            )

                            expenses.append(newExpense)

                            expenseName = ""
                            expenseAmount = ""
                        }

                    }) {
                        Text("Add Expense")
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(10)
                    }
                }
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(12)

                // Expense List
                Text("Recent Expenses")
                    .font(.headline)

                List {
                    ForEach(expenses) { expense in
                        HStack {
                            VStack(alignment: .leading) {
                                Text(expense.name)
                                    .bold()

                                Text(expense.category)
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }

                            Spacer()

                            Text("₹\(expense.amount, specifier: "%.2f")")
                                .foregroundColor(.red)

                            // Delete Button
                            Button(action: {
                                expenses.removeAll { $0.id == expense.id }
                            }) {
                                Image(systemName: "trash")
                                    .foregroundColor(.red)
                            }
                        }
                    }
                }

            }
            .padding()
            .navigationBarHidden(true)
        }
    }
}

#Preview {
    ContentView()
}
