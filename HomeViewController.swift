import UIKit

class HomeViewController: UIViewController {
    // MARK: - UI elements

    private let scrollView = UIScrollView()
    private let contentView = UIView()

    let titleLabel = UILabel()
    let fromView = UIView()
    let toView = UIView()
    let orderButton = UIButton(type: .system)
    let formButton = UIButton(type: .system)
    let partnersButton = UIButton(type: .system)
    let jsonButton = UIButton(type: .system)
    let carImageView = UIImageView()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        navigationItem.title = "CityTaxi"

        setupScrollView()
        setupUI()
    }

    private func setupScrollView() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),

            contentView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor)
        ])
    }

    private func setupUI() {
        // Big header
        titleLabel.text = "Куда едем?"
        titleLabel.font = UIFont.systemFont(ofSize: 32, weight: .bold)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(titleLabel)

        // Car image using SF Symbol
        carImageView.image = UIImage(systemName: "car.fill")?.withTintColor(.systemYellow, renderingMode: .alwaysOriginal)
        carImageView.contentMode = .scaleAspectFit
        carImageView.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(carImageView)

        // From and To blocks
        setupAddressBlock(view: fromView, text: "Моё местоположение")
        setupAddressBlock(view: toView, text: "Введите адрес")

        // Main order button
        setupFilledButton(orderButton, title: "Заказать такси")
        orderButton.addTarget(self, action: #selector(orderTapped), for: .touchUpInside)
        contentView.addSubview(orderButton)

        // Button to open order form
        setupFilledButton(formButton, title: "Оформить заказ")
        formButton.addTarget(self, action: #selector(openOrderForm), for: .touchUpInside)
        contentView.addSubview(formButton)

        // Button to open partners screen with WKWebView
        setupOutlinedButton(partnersButton, title: "Партнёры по маршруту")
        partnersButton.addTarget(self, action: #selector(openPartners), for: .touchUpInside)
        contentView.addSubview(partnersButton)

        // Button to open the screen with data imported from local JSON file
        setupOutlinedButton(jsonButton, title: "Новости и акции")
        jsonButton.addTarget(self, action: #selector(openTaxiNews), for: .touchUpInside)
        contentView.addSubview(jsonButton)

        // Layout
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 16),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),

            carImageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            carImageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            carImageView.widthAnchor.constraint(equalToConstant: 64),
            carImageView.heightAnchor.constraint(equalToConstant: 64),

            fromView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 24),
            fromView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            fromView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            fromView.heightAnchor.constraint(equalToConstant: 50),

            toView.topAnchor.constraint(equalTo: fromView.bottomAnchor, constant: 12),
            toView.leadingAnchor.constraint(equalTo: fromView.leadingAnchor),
            toView.trailingAnchor.constraint(equalTo: fromView.trailingAnchor),
            toView.heightAnchor.constraint(equalTo: fromView.heightAnchor),

            orderButton.topAnchor.constraint(equalTo: toView.bottomAnchor, constant: 20),
            orderButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            orderButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            orderButton.heightAnchor.constraint(equalToConstant: 50),

            formButton.topAnchor.constraint(equalTo: orderButton.bottomAnchor, constant: 20),
            formButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            formButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            formButton.heightAnchor.constraint(equalToConstant: 44),

            partnersButton.topAnchor.constraint(equalTo: formButton.bottomAnchor, constant: 12),
            partnersButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            partnersButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            partnersButton.heightAnchor.constraint(equalToConstant: 44),

            jsonButton.topAnchor.constraint(equalTo: partnersButton.bottomAnchor, constant: 12),
            jsonButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            jsonButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            jsonButton.heightAnchor.constraint(equalToConstant: 44),
            jsonButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -24)
        ])
    }

    private func setupAddressBlock(view block: UIView, text: String) {
        block.backgroundColor = UIColor(white: 0.97, alpha: 1)
        block.layer.cornerRadius = 8
        block.translatesAutoresizingMaskIntoConstraints = false

        let label = UILabel()
        label.text = text
        label.translatesAutoresizingMaskIntoConstraints = false

        block.addSubview(label)
        contentView.addSubview(block)

        NSLayoutConstraint.activate([
            label.centerYAnchor.constraint(equalTo: block.centerYAnchor),
            label.leadingAnchor.constraint(equalTo: block.leadingAnchor, constant: 12)
        ])
    }

    private func setupFilledButton(_ button: UIButton, title: String) {
        button.setTitle(title, for: .normal)
        button.backgroundColor = .systemYellow
        button.setTitleColor(.black, for: .normal)
        button.layer.cornerRadius = 10
        button.translatesAutoresizingMaskIntoConstraints = false
    }

    private func setupOutlinedButton(_ button: UIButton, title: String) {
        button.setTitle(title, for: .normal)
        button.backgroundColor = UIColor(white: 0.98, alpha: 1)
        button.setTitleColor(.black, for: .normal)
        button.layer.cornerRadius = 10
        button.layer.borderWidth = 1
        button.layer.borderColor = UIColor.systemYellow.cgColor
        button.translatesAutoresizingMaskIntoConstraints = false
    }

    // MARK: - Actions

    @objc func orderTapped() {
        openOrderForm()
    }

    @objc func openOrderForm() {
        let form = OrderFormViewController()
        navigationController?.pushViewController(form, animated: true)
    }

    @objc func openPartners() {
        let partnersVC = PartnersViewController()
        navigationController?.pushViewController(partnersVC, animated: true)
    }

    @objc func openTaxiNews() {
        let newsVC = TaxiNewsViewController()
        navigationController?.pushViewController(newsVC, animated: true)
    }
}
