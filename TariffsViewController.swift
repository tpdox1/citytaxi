import UIKit

class TariffsViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        title = "Тарифы"

        // Create tariff cards
        let tariffs: [(String,String)] = [("Эконом", "от 199 ₽"), ("Комфорт", "от 299 ₽"), ("Бизнес", "от 599 ₽"), ("Минивэн", "от 799 ₽")]

        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)

        for t in tariffs {
            let card = makeTariffCard(title: t.0, price: t.1)
            stack.addArrangedSubview(card)
        }

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16)
        ])
    }

    private func makeTariffCard(title: String, price: String) -> UIView {
        let container = UIView()
        container.backgroundColor = UIColor(white: 0.98, alpha: 1)
        container.layer.cornerRadius = 10
        container.translatesAutoresizingMaskIntoConstraints = false

        let icon = UIImageView(image: UIImage(systemName: "car.fill"))
        icon.tintColor = .systemYellow
        icon.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(icon)

        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = UIFont.boldSystemFont(ofSize: 16)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(titleLabel)

        let priceLabel = UILabel()
        priceLabel.text = price
        priceLabel.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(priceLabel)

        let selectButton = UIButton(type: .system)
        selectButton.setTitle("Выбрать", for: .normal)
        selectButton.backgroundColor = .systemYellow
        selectButton.setTitleColor(.black, for: .normal)
        selectButton.layer.cornerRadius = 8
        selectButton.translatesAutoresizingMaskIntoConstraints = false
        selectButton.addTarget(self, action: #selector(selectTariff(_:)), for: .touchUpInside)
        container.addSubview(selectButton)

        NSLayoutConstraint.activate([
            icon.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 12),
            icon.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            icon.widthAnchor.constraint(equalToConstant: 40),
            icon.heightAnchor.constraint(equalToConstant: 40),

            titleLabel.topAnchor.constraint(equalTo: container.topAnchor, constant: 12),
            titleLabel.leadingAnchor.constraint(equalTo: icon.trailingAnchor, constant: 12),

            priceLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 4),
            priceLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),

            selectButton.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -12),
            selectButton.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            selectButton.widthAnchor.constraint(equalToConstant: 100),
            selectButton.heightAnchor.constraint(equalToConstant: 36),

            container.heightAnchor.constraint(greaterThanOrEqualToConstant: 80)
        ])

        return container
    }

    @objc func selectTariff(_ sender: UIButton) {
        // Show alert when tariff is selected
        let alert = UIAlertController(title: "Тариф выбран", message: nil, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "ОК", style: .default))
        present(alert, animated: true)
    }
}
