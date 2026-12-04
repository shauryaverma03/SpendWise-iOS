import UIKit

class ProfileViewController: UIViewController {

    // MARK: - IBOutlets

    @IBOutlet weak var userProfileCardView: UIView!
    @IBOutlet weak var profileAvatarImageView: UIImageView!
    @IBOutlet weak var userNameLabel: UILabel!
    @IBOutlet weak var userEmailLabel: UILabel!

    @IBOutlet weak var accountSettingsCardView: UIView!
    @IBOutlet weak var editProfileRowView: UIView!
    @IBOutlet weak var notificationsRowView: UIView!
    @IBOutlet weak var currencyRowView: UIView!

    @IBOutlet weak var logoutButton: UIButton!

    // MARK: - View Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
    }
    
    // MARK: - UI Setup

    private func setupUI() {

        userProfileCardView.layer.cornerRadius = 20
        userProfileCardView.clipsToBounds = true

        accountSettingsCardView.layer.cornerRadius = 20
        accountSettingsCardView.clipsToBounds = true

        logoutButton.layer.cornerRadius = 16
        logoutButton.clipsToBounds = true

        profileAvatarImageView.contentMode = .scaleAspectFit
    }
    
}
