import UIKit

class HistoryViewController: UIViewController {

    @IBOutlet weak var summaryCardView: UIView!
    @IBOutlet weak var transactionFilterControl: UISegmentedControl!
    @IBOutlet weak var transactionsTableView: UITableView!
    @IBOutlet weak var totalIncomeLabel: UILabel!
    @IBOutlet weak var totalExpenseLabel: UILabel!

    private let viewModel = HistoryViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()
        updateSummaryCard()

        setupUI()
        setupTableView()
        setupFilter()
    }

    private func setupUI() {
        summaryCardView.layer.cornerRadius = 16
        summaryCardView.clipsToBounds = true
    }

    private func setupTableView() {
        transactionsTableView.delegate = self
        transactionsTableView.dataSource = self

        transactionsTableView.rowHeight = 80
        transactionsTableView.separatorStyle = .none
        transactionsTableView.backgroundColor = .clear
    }

    private func setupFilter() {
        transactionFilterControl.selectedSegmentIndex = 0

        transactionFilterControl.addTarget(
            self,
            action: #selector(filterChanged(_:)),
            for: .valueChanged
        )
    }

    @objc private func filterChanged(
        _ sender: UISegmentedControl
    ) {
        viewModel.filterTransactions(
            by: sender.selectedSegmentIndex
        )

        transactionsTableView.reloadData()
    }
    private func updateSummaryCard() {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.locale = Locale(identifier: "en_IN")
        formatter.minimumFractionDigits = 0
        formatter.maximumFractionDigits = 0

        totalIncomeLabel.text = formatter.string(
            from: NSDecimalNumber(decimal: viewModel.monthlyIncome)
        )

        totalExpenseLabel.text = formatter.string(
            from: NSDecimalNumber(decimal: viewModel.monthlyExpenses)
        )
    }
}




extension HistoryViewController:
    UITableViewDataSource, UITableViewDelegate {

    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {

        return viewModel.filteredTransactions.count
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: "TransactionCell",
            for: indexPath
        ) as! TransactionCell

        let transaction =
            viewModel.filteredTransactions[indexPath.row]

        cell.transactionNameLabel.text = transaction.name

        let formatter = DateFormatter()
        formatter.dateFormat = "dd MMM, h:mm a"

        cell.transactionDateLabel.text =
            formatter.string(from: transaction.date)

        let amountFormatter = NumberFormatter()
        amountFormatter.numberStyle = .decimal
        amountFormatter.locale = Locale(identifier: "en_IN")

        let amount = amountFormatter.string(
            from: NSDecimalNumber(decimal: transaction.amount)
        ) ?? "\(transaction.amount)"

        let isIncome = transaction.type == .income

        cell.transactionAmountLabel.text =
            "\(isIncome ? "+" : "-")₹\(amount)"

        cell.transactionAmountLabel.textColor =
            isIncome ? .systemGreen : .systemRed

        cell.categoryImageView.image =
            UIImage(systemName: transaction.iconName)

        cell.categoryImageView.tintColor =
            isIncome ? .systemGreen : .systemOrange

        cell.categoryIconView.backgroundColor =
            (isIncome ? UIColor.systemGreen : UIColor.systemOrange)
                .withAlphaComponent(0.12)

        cell.categoryIconView.layer.cornerRadius = 10
        cell.transactionCardView.layer.cornerRadius = 12

        cell.backgroundColor = .clear
        cell.selectionStyle = .none

        return cell
    }
}
