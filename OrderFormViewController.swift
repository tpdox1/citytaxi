import UIKit

class OrderFormViewController: UIViewController {
    let fromField = UITextField()
    let toField = UITextField()
    let commentField = UITextField()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        title = "Оформление заказа"

        fromField.placeholder = "Откуда"
        fromField.borderStyle = .roundedRect
        fromField.translatesAutoresizingMaskIntoConstraints = false

        toField.placeholder = "Куда"
        toField.borderStyle = .roundedRect
        toField.translatesAutoresizingMaskIntoConstraints = false

        commentField.placeholder = "Комментарий водителю"
        commentField.borderStyle = .roundedRect
        commentField.translatesAutoresizingMaskIntoConstraints = false

        let confirmButton = UIButton(type: .system)
        confirmButton.setTitle("Подтвердить заказ", for: .normal)
        confirmButton.backgroundColor = .systemYellow
        confirmButton.setTitleColor(.black, for: .normal)
        confirmButton.layer.cornerRadius = 8
        confirmButton.translatesAutoresizingMaskIntoConstraints = false
        confirmButton.addTarget(self, action: #selector(confirmTapped), for: .touchUpInside)

        let backButton = UIButton(type: .system)
        backButton.setTitle("Назад", for: .normal)
        backButton.translatesAutoresizingMaskIntoConstraints = false
        backButton.addTarget(self, action: #selector(backTapped), for: .touchUpInside)

        let stack = UIStackView(arrangedSubviews: [fromField, toField, commentField, confirmButton, backButton])
        stack.axis = .vertical
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            confirmButton.heightAnchor.constraint(equalToConstant: 48)
        ])
    }

    // MARK: - Actions

    @objc func backTapped() {
        navigationController?.popViewController(animated: true)
    }

    @objc func confirmTapped() {
        let from = fromField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let to = toField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let comment = commentField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""

        // Простая проверка формы. Она нужна, чтобы в базу не попадали пустые заказы.
        guard !from.isEmpty, !to.isEmpty else {
            let alert = UIAlertController(
                title: "Заполните адреса",
                message: "Укажите, откуда и куда нужно ехать.",
                preferredStyle: .alert
            )
            alert.addAction(UIAlertAction(title: "ОК", style: .default))
            present(alert, animated: true)
            return
        }

        let confirmVC = OrderConfirmViewController(from: from, to: to, comment: comment)
        navigationController?.pushViewController(confirmVC, animated: true)
    }
}
