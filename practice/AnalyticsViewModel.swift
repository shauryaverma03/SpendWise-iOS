
import Foundation

class AnalyticsViewModel {

    private let historyViewModel = HistoryViewModel()

    private var selectedPeriod = 0

    func updatePeriod(_ index: Int) {
        selectedPeriod = index
    }

    var filteredTransactions: [Transaction] {

        let calendar = Calendar.current
        let now = Date()

        return historyViewModel.transactions.filter { transaction in

            switch selectedPeriod {

            case 0:
                return calendar.isDate(
                    transaction.date,
                    equalTo: now,
                    toGranularity: .month
                )

            case 1:
                let current = calendar.dateComponents(
                    [.year, .month], from: now
                )

                let date = calendar.dateComponents(
                    [.year, .month], from: transaction.date
                )

                let currentQuarter = ((current.month ?? 1) - 1) / 3
                let transactionQuarter = ((date.month ?? 1) - 1) / 3

                return current.year == date.year &&
                       currentQuarter == transactionQuarter

            case 2:
                return calendar.isDate(
                    transaction.date,
                    equalTo: now,
                    toGranularity: .year
                )

            default:
                return true
            }
        }
    }

    var totalIncome: Decimal {
        filteredTransactions
            .filter { $0.type == .income }
            .reduce(Decimal.zero) { $0 + $1.amount }
    }

    var totalExpenses: Decimal {
        filteredTransactions
            .filter { $0.type == .expense }
            .reduce(Decimal.zero) { $0 + $1.amount }
    }

    var expensePercentage: Double {

        guard totalIncome > 0 else {
            return 0
        }

        return NSDecimalNumber(
            decimal: (totalExpenses / totalIncome) * 100
        ).doubleValue
    }

    var categoryExpenses: [(name: String, amount: Decimal)] {

        let expenses = filteredTransactions.filter {
            $0.type == .expense
        }

        let grouped = Dictionary(grouping: expenses) {
            $0.name
        }

        return grouped.map { name, transactions in
            (
                name: name,
                amount: transactions.reduce(Decimal.zero) {
                    $0 + $1.amount
                }
            )
        }
        .sorted { $0.amount > $1.amount }
    }
}
