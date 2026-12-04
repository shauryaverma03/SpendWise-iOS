import Foundation

class HistoryViewModel {

    private(set) var transactions: [Transaction] = [
        Transaction(
            id: UUID(),
            name: "Food & Dining",
            amount: 450,
            date: Date(),
            type: .expense,
            iconName: "fork.knife"
        ),
        Transaction(
            id: UUID(),
            name: "Salary",
            amount: 35000,
            date: Date(),
            type: .income,
            iconName: "wallet.pass"
        ),
        Transaction(
            id: UUID(),
            name: "Shopping",
            amount: 2500,
            date: Date(),
            type: .expense,
            iconName: "bag"
        ),
        Transaction(
            id: UUID(),
            name: "Transport",
            amount: 350,
            date: Date(),
            type: .expense,
            iconName: "car"
        ),
        Transaction(
            id: UUID(),
            name: "Rent",
            amount: 7200,
            date: Date(),
            type: .expense,
            iconName: "house"
        )
    ]

    private(set) var filteredTransactions: [Transaction] = []

    init() {
        filteredTransactions = transactions
    }

    func filterTransactions(by index: Int) {
        switch index {
        case 1:
            filteredTransactions = transactions.filter {
                $0.type == .income
            }

        case 2:
            filteredTransactions = transactions.filter {
                $0.type == .expense
            }

        default:
            filteredTransactions = transactions
        }
    }

    var totalIncome: Decimal {
        transactions
            .filter { $0.type == .income }
            .reduce(Decimal.zero) { $0 + $1.amount }
    }

    var totalExpenses: Decimal {
        transactions
            .filter { $0.type == .expense }
            .reduce(Decimal.zero) { $0 + $1.amount }
    }

    var totalBalance: Decimal {
        totalIncome - totalExpenses
    }
    
    var monthlyTransactions: [Transaction] {
        transactions.filter {
            Calendar.current.isDate(
                $0.date,
                equalTo: Date(),
                toGranularity: .month
            )
        }
    }

    var monthlyIncome: Decimal {
        monthlyTransactions
            .filter { $0.type == .income }
            .reduce(Decimal.zero) { $0 + $1.amount }
    }

    var monthlyExpenses: Decimal {
        monthlyTransactions
            .filter { $0.type == .expense }
            .reduce(Decimal.zero) { $0 + $1.amount }
    }
}
