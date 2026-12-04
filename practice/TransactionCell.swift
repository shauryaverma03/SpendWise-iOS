import UIKit

class TransactionCell: UITableViewCell {

    @IBOutlet weak var transactionCardView: UIView!
    @IBOutlet weak var categoryIconView: UIView!
    @IBOutlet weak var categoryImageView: UIImageView!
    @IBOutlet weak var transactionNameLabel: UILabel!
    @IBOutlet weak var transactionDateLabel: UILabel!
    @IBOutlet weak var transactionAmountLabel: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()

        selectionStyle = .none
        backgroundColor = .clear
        contentView.backgroundColor = .clear

        transactionCardView.layer.cornerRadius = 16
        transactionCardView.clipsToBounds = true

        categoryIconView.layer.cornerRadius = 12
        categoryIconView.clipsToBounds = true
    }
}
