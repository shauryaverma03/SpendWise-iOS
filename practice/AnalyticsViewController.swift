import UIKit

class AnalyticsViewController: UIViewController {

    @IBOutlet weak var periodFilterControl: UISegmentedControl!
    @IBOutlet weak var expenseSummaryCardView: UIView!
    @IBOutlet weak var totalExpenseLabel: UILabel!
    @IBOutlet weak var expensePercentageLabel: UILabel!
    @IBOutlet weak var spendingBreakdownCardView: UIView!
    @IBOutlet weak var donutChartView: DonutChartView!
    @IBOutlet weak var categoryLegendStackView: UIStackView!

    private let viewModel = AnalyticsViewModel()

    private let chartColors: [UIColor] = [
        .systemIndigo,
        .systemOrange,
        .systemGreen,
        .systemBlue,
        .systemPink,
        .systemPurple,
        .systemTeal,
        .systemYellow
    ]

    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
        updateAnalytics()
    }

    // MARK: - UI Setup

    private func setupUI() {

        expenseSummaryCardView.layer.cornerRadius = 16
        expenseSummaryCardView.clipsToBounds = true

        spendingBreakdownCardView.layer.cornerRadius = 16
        spendingBreakdownCardView.clipsToBounds = true

        donutChartView.backgroundColor = .clear
        donutChartView.isOpaque = false
        donutChartView.contentMode = .redraw

        periodFilterControl.selectedSegmentIndex = 0
    }

    // MARK: - Update Analytics

    private func updateAnalytics() {

        let formatter = NumberFormatter()

        formatter.numberStyle = .currency
        formatter.locale = Locale(identifier: "en_IN")
        formatter.minimumFractionDigits = 0
        formatter.maximumFractionDigits = 0

        let expenseText = formatter.string(
            from: NSDecimalNumber(
                decimal: viewModel.totalExpenses
            )
        ) ?? "₹0"

        totalExpenseLabel.text = expenseText

        expensePercentageLabel.text = String(
            format: "%.0f%% of your total income",
            viewModel.expensePercentage
        )

        donutChartView.totalText = expenseText

        let categories = viewModel.categoryExpenses

        donutChartView.segments = categories.enumerated().map {
            index, category in

            DonutChartView.Segment(
                value: CGFloat(
                    NSDecimalNumber(
                        decimal: category.amount
                    ).doubleValue
                ),
                color: chartColors[
                    index % chartColors.count
                ]
            )
        }
        updateCategoryLegend()
    }
    
    
    private func updateCategoryLegend() {

        // Remove existing legend rows
        categoryLegendStackView.arrangedSubviews.forEach {
            categoryLegendStackView.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }

        let categories = viewModel.categoryExpenses
        let segments = donutChartView.segments

        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.locale = Locale(identifier: "en_IN")
        formatter.maximumFractionDigits = 0

        for (index, category) in categories.enumerated() {

            // Horizontal row
            let row = UIStackView()
            row.axis = .horizontal
            row.alignment = .center
            row.distribution = .fill
            row.spacing = 8

            // Coloured circle
            let colorView = UIView()

            colorView.backgroundColor =
                index < segments.count
                ? segments[index].color
                : .systemGray

            colorView.layer.cornerRadius = 5
            colorView.translatesAutoresizingMaskIntoConstraints = false

            NSLayoutConstraint.activate([
                colorView.widthAnchor.constraint(equalToConstant: 10),
                colorView.heightAnchor.constraint(equalToConstant: 10)
            ])

            // Category name
            let nameLabel = UILabel()
            nameLabel.text = category.name
            nameLabel.font = .systemFont(ofSize: 13, weight: .medium)
            nameLabel.textColor = UIColor(
                red: 8.0 / 255,
                green: 43.0 / 255,
                blue: 64.0 / 255,
                alpha: 1
            )

            // Expense amount
            let amountLabel = UILabel()

            amountLabel.text = formatter.string(
                from: NSDecimalNumber(decimal: category.amount)
            )

            amountLabel.font = .systemFont(
                ofSize: 13,
                weight: .semibold
            )

            amountLabel.textColor = nameLabel.textColor
            amountLabel.textAlignment = .right

            amountLabel.setContentHuggingPriority(
                .required,
                for: .horizontal
            )

            row.addArrangedSubview(colorView)
            row.addArrangedSubview(nameLabel)
            row.addArrangedSubview(amountLabel)

            categoryLegendStackView.addArrangedSubview(row)
        }
    }
}
