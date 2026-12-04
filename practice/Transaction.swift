import Foundation

enum TransactionType {
    case income
    case expense
}

struct Transaction {
    let id: UUID
    let name: String
    let amount: Decimal
    let date: Date
    let type: TransactionType
    let iconName: String
}
