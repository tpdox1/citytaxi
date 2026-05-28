import UIKit

class OrdersHistoryViewController: UIViewController {
    private let viewModel = OrdersHistoryViewModel()

    private let scrollView = UIScrollView()
    private let contentView = UIView()
    private let stack = UIStackView()
    private let emptyLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        title = "История поездок"

        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "Очистить",
            style: .plain,
            target: self,
            action: #selector(clearHistory)
        )

        setupUI()
        setupLayout()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        reloadOrders()
    }

    private func setupUI() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)

        stack.axis = .vertical
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(stack)

        emptyLabel.text = "История пока пустая. Оформите заказ, и он появится на этом экране."
        emptyLabel.textAlignment = .center
        emptyLabel.textColor = .gray
        emptyLabel.numberOfLines = 0
        emptyLabel.font = UIFont.systemFont(ofSize: 16)
        emptyLabel.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(emptyLabel)
    }

    private func setupLayout() {
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            contentView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor),

            stack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 16),
            stack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            stack.bottomAnchor.constraint(lessThanOrEqualTo: contentView.bottomAnchor, constant: -16),

            emptyLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 80),
            emptyLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 24),
            emptyLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -24),
            emptyLabel.bottomAnchor.constraint(lessThanOrEqualTo: contentView.bottomAnchor, constant: -24)
        ])
    }

    private func reloadOrders() {
        viewModel.loadOrders()

        stack.arrangedSubviews.forEach { view in
            stack.removeArrangedSubview(view)
            view.removeFromSuperview()
        }

        emptyLabel.isHidden = !viewModel.isEmpty
        navigationItem.rightBarButtonItem?.isEnabled = !viewModel.isEmpty

        for order in viewModel.orders {
            let viewTrip = makeTripView(order: order)
            stack.addArrangedSubview(viewTrip)
        }
    }

    private func makeTripView(order: TaxiOrder) -> UIView {
        let container = UIView()
        container.backgroundColor = UIColor(white: 0.98, alpha: 1)
        container.layer.cornerRadius = 10
        container.translatesAutoresizingMaskIntoConstraints = false

        let routeLabel = UILabel()
        routeLabel.text = order.routeTitle
        routeLabel.font = UIFont.boldSystemFont(ofSize: 16)
        routeLabel.numberOfLines = 0
        routeLabel.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(routeLabel)

        let dateLabel = UILabel()
        dateLabel.text = order.dateText
        dateLabel.font = UIFont.systemFont(ofSize: 12)
        dateLabel.textColor = .gray
        dateLabel.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(dateLabel)

        let commentLabel = UILabel()
        commentLabel.text = order.comment.isEmpty ? "Комментарий: нет" : "Комментарий: \(order.comment)"
        commentLabel.font = UIFont.systemFont(ofSize: 13)
        commentLabel.textColor = .darkGray
        commentLabel.numberOfLines = 0
        commentLabel.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(commentLabel)

        let priceLabel = UILabel()
        priceLabel.text = order.priceText
        priceLabel.font = UIFont.boldSystemFont(ofSize: 16)
        priceLabel.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(priceLabel)

        let repeatButton = UIButton(type: .system)
        repeatButton.setTitle("Повторить поездку", for: .normal)
        repeatButton.translatesAutoresizingMaskIntoConstraints = false
        repeatButton.addTarget(self, action: #selector(repeatTrip), for: .touchUpInside)
        container.addSubview(repeatButton)

        NSLayoutConstraint.activate([
            routeLabel.topAnchor.constraint(equalTo: container.topAnchor, constant: 12),
            routeLabel.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 12),
            routeLabel.trailingAnchor.constraint(equalTo: priceLabel.leadingAnchor, constant: -12),

            priceLabel.topAnchor.constraint(equalTo: container.topAnchor, constant: 12),
            priceLabel.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -12),
            priceLabel.widthAnchor.constraint(greaterThanOrEqualToConstant: 60),

            dateLabel.topAnchor.constraint(equalTo: routeLabel.bottomAnchor, constant: 4),
            dateLabel.leadingAnchor.constraint(equalTo: routeLabel.leadingAnchor),
            dateLabel.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -12),

            commentLabel.topAnchor.constraint(equalTo: dateLabel.bottomAnchor, constant: 6),
            commentLabel.leadingAnchor.constraint(equalTo: routeLabel.leadingAnchor),
            commentLabel.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -12),

            repeatButton.topAnchor.constraint(equalTo: commentLabel.bottomAnchor, constant: 8),
            repeatButton.leadingAnchor.constraint(equalTo: routeLabel.leadingAnchor),
            repeatButton.bottomAnchor.constraint(equalTo: container.bottomAnchor, constant: -12),

            container.heightAnchor.constraint(greaterThanOrEqualToConstant: 110)
        ])

        return container
    }

    @objc func repeatTrip() {
        let alert = UIAlertController(
            title: "Повтор",
            message: "Поездка добавлена к заказу",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "ОК", style: .default))
        present(alert, animated: true)
    }

    @objc private func clearHistory() {
        let alert = UIAlertController(
            title: "Очистить историю?",
            message: "Все сохранённые поездки будут удалены из локальной базы данных.",
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(title: "Отмена", style: .cancel))
        alert.addAction(UIAlertAction(title: "Очистить", style: .destructive) { [weak self] _ in
            self?.viewModel.clearOrders()
            self?.reloadOrders()
        })

        present(alert, animated: true)
    }
}
