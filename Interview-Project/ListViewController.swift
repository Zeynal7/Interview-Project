import UIKit

// Review the ListViewController and comment on the problems, and any improvements that can be done.
// There are at least 5 improvements
final class ListViewController: UITableViewController {
    private let viewModel = ViewModel()
    private var listItems = [String]() {
        didSet {
            tableView.reloadData()
        }
    }

    private lazy var button1 = Button(action: self.doSomething)
    private lazy var button2: Button = { [unowned self] in
        Button(action: self.doSomething)
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        updateList()
    }

    func updateList() {
        viewModel.fetchListItems { items in
            for item in items {
                self.listItems.append(item.data)
            }
        }
    }

    func setupView() {
        title = "List"
        view.backgroundColor = .systemBackground

        button1.setTitle("Button 1", for: .normal)
        button1.setTitleColor(.white, for: .normal)
        button1.backgroundColor = .systemBlue
        button2.setTitle("Button 2", for: .normal)
        button2.setTitleColor(.white, for: .normal)
        button2.backgroundColor = .systemGreen

        let stack = UIStackView(arrangedSubviews: [button1, button2])
        stack.axis = .horizontal
        stack.distribution = .fillEqually
        stack.spacing = 12
        stack.layoutMargins = UIEdgeInsets(top: 12, left: 16, bottom: 12, right: 16)
        stack.isLayoutMarginsRelativeArrangement = true
        stack.frame = CGRect(x: 0, y: 0, width: tableView.bounds.width, height: 64)
        tableView.tableHeaderView = stack
        // Sets up view
    }

    func doSomething() {
        print(Date().timeIntervalSince1970)
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        listItems.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell(style: .default, reuseIdentifier: nil)
        cell.textLabel?.text = listItems[indexPath.row]
        return cell
    }
}

// No need to review
final class ViewModel {
    func fetchListItems(completion: @escaping ([ListItem]) -> Void) {
        DispatchQueue.global().asyncAfter(deadline: .now() + 5) {
            completion([
                .init(data: "a"),
                .init(data: "b"),
                .init(data: "c"),
                .init(data: "d"),
            ])
        }
    }
}

// No need to review
struct ListItem {
    let data: String
}

// No need to review
final class Button: UIButton {
    private let action: (() -> Void)!

    init(action: @escaping () -> Void) {
        self.action = action
        super.init(frame: .zero)
        setAction()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func setAction() {
        addAction(
            .init(handler: { [unowned self] _ in self.action!() }),
            for: .touchUpInside
        )
    }
}
