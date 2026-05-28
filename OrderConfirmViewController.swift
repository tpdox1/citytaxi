import UIKit

class OrderConfirmViewController: UIViewController {
    let from: String
    let to: String
    let comment: String
    private let price: Int

    // UI
    let infoLabel = UILabel()
    let fromLabel = UILabel()
    let toLabel = UILabel()
    let commentLabel = UILabel()
    let priceLabel = UILabel()

    init(from: String, to: String, comment: String) {
        self.from = from
        self.to = to
        self.comment = comment
        self.price = OrderConfirmViewController.calculatePrice(from: from, to: to)
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        title = "Подтверждение заказа"

        infoLabel.text = "Проверьте данные поездки"
        infoLabel.font = UIFont.boldSystemFont(ofSize: 18)
        infoLabel.translatesAutoresizingMaskIntoConstraints = false

        fromLabel.text = "Откуда: \(from)"
        fromLabel.numberOfLines = 0
        fromLabel.translatesAutoresizingMaskIntoConstraints = false

        toLabel.text = "Куда: \(to)"
        toLabel.numberOfLines = 0
        toLabel.translatesAutoresizingMaskIntoConstraints = false

        commentLabel.text = comment.isEmpty ? "Комментарий: нет" : "Комментарий: \(comment)"
        commentLabel.numberOfLines = 0
        commentLabel.translatesAutoresizingMaskIntoConstraints = false

        priceLabel.text = "Стоимость: \(price) ₽"
        priceLabel.font = UIFont.boldSystemFont(ofSize: 17)
        priceLabel.translatesAutoresizingMaskIntoConstraints = false

        let orderButton = UIButton(type: .system)
        orderButton.setTitle("Заказать такси", for: .normal)
        orderButton.backgroundColor = .systemYellow
        orderButton.setTitleColor(.black, for: .normal)
        orderButton.layer.cornerRadius = 8
        orderButton.translatesAutoresizingMaskIntoConstraints = false
        orderButton.addTarget(self, action: #selector(orderTapped), for: .touchUpInside)

        let editButton = UIButton(type: .system)
        editButton.setTitle("Изменить данные", for: .normal)
        editButton.translatesAutoresizingMaskIntoConstraints = false
        editButton.addTarget(self, action: #selector(editTapped), for: .touchUpInside)

        let stack = UIStackView(arrangedSubviews: [infoLabel, fromLabel, toLabel, commentLabel, priceLabel, orderButton, editButton])
        stack.axis = .vertical
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            orderButton.heightAnchor.constraint(equalToConstant: 48)
        ])
    }

    @objc func orderTapped() {
        // Создаём объект заказа и сохраняем его в локальную базу данных Core Data.
        let order = TaxiOrder(
            id: UUID().uuidString,
            fromAddress: from,
            toAddress: to,
            comment: comment,
            date: Date(),
            price: price
        )

        OrderStorageService.shared.saveOrder(order)

        let alert = UIAlertController(
            title: "Такси заказано",
            message: "Заказ сохранён в истории поездок.",
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(title: "ОК", style: .default) { [weak self] _ in
            self?.navigationController?.popToRootViewController(animated: true)
        })

        alert.addAction(UIAlertAction(title: "Открыть историю", style: .default) { [weak self] _ in
            self?.navigationController?.popToRootViewController(animated: false)
            self?.tabBarController?.selectedIndex = 3
        })

        present(alert, animated: true)
    }

    @objc func editTapped() {
        // Возвращаемся назад на экран ввода (OrderFormViewController)
        navigationController?.popViewController(animated: true)
    }

    private static func calculatePrice(from: String, to: String) -> Int {
        // Учебный расчёт стоимости без реального API такси.
        // Цена зависит от длины введённых адресов, чтобы она немного отличалась у разных заказов.
        let basePrice = 199
        let coefficient = max(from.count + to.count, 1) % 8
        return basePrice + coefficient * 35
    }
}
