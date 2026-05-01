import UIKit

final class HomeViewController: UIViewController {

    private lazy var openListButton: UIButton = {
        var config = UIButton.Configuration.filled()
        config.title = "Open List"
        config.contentInsets = NSDirectionalEdgeInsets(top: 12, leading: 24, bottom: 12, trailing: 24)
        let button = UIButton(configuration: config)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(openListTapped), for: .touchUpInside)
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Home"
        view.backgroundColor = .systemBackground
        view.addSubview(openListButton)
        NSLayoutConstraint.activate([
            openListButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            openListButton.centerYAnchor.constraint(equalTo: view.centerYAnchor),
        ])
    }

    @objc private func openListTapped() {
        navigationController?.pushViewController(ListViewController(), animated: true)
    }
}
