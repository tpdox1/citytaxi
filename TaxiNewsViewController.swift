import UIKit

// Модель одной записи из JSON-файла.
// Названия свойств совпадают с ключами в city_taxi_news.json.
struct TaxiNewsItem: Codable {
    let id: Int
    let title: String
    let category: String
    let date: String
    let description: String
    let type: String
    let iconSystemName: String
}

class TaxiNewsViewController: UIViewController {
    // MARK: - UI элементы

    private let titleLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let countLabel = UILabel()
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    private let newsStack = UIStackView()

    // Здесь хранится массив данных, загруженный из JSON-файла.
    private var newsItems: [TaxiNewsItem] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        title = "JSON"

        setupUI()
        setupLayout()
        loadNewsFromJSON()
        showNewsCards()
    }

    // MARK: - Загрузка JSON

    private func loadNewsFromJSON() {
        // Ищем файл city_taxi_news.json внутри Bundle приложения.
        guard let fileURL = Bundle.main.url(forResource: "city_taxi_news", withExtension: "json") else {
            showError(message: "JSON-файл не найден в проекте")
            return
        }

        do {
            // Считываем данные из файла.
            let data = try Data(contentsOf: fileURL)

            // Преобразуем JSON-массив в массив Swift-объектов TaxiNewsItem.
            newsItems = try JSONDecoder().decode([TaxiNewsItem].self, from: data)
            countLabel.text = "Загружено из JSON: \(newsItems.count) записей"
        } catch {
            showError(message: "Не удалось прочитать данные из JSON")
        }
    }

    // MARK: - Настройка интерфейса

    private func setupUI() {
        titleLabel.text = "Новости и акции CityTaxi"
        titleLabel.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        titleLabel.numberOfLines = 0
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(titleLabel)

        descriptionLabel.text = "Данные на этом экране загружаются из локального JSON-файла и отображаются в виде карточек."
        descriptionLabel.font = UIFont.systemFont(ofSize: 15)
        descriptionLabel.textColor = .darkGray
        descriptionLabel.numberOfLines = 0
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(descriptionLabel)

        countLabel.text = "Загружено из JSON: 0 записей"
        countLabel.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        countLabel.textColor = .systemGray
        countLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(countLabel)

        scrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)

        contentView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(contentView)

        newsStack.axis = .vertical
        newsStack.spacing = 12
        newsStack.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(newsStack)
    }

    private func setupLayout() {
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),

            descriptionLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            descriptionLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            descriptionLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),

            countLabel.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 12),
            countLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            countLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),

            scrollView.topAnchor.constraint(equalTo: countLabel.bottomAnchor, constant: 16),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),

            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),

            newsStack.topAnchor.constraint(equalTo: contentView.topAnchor),
            newsStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            newsStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            newsStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -16)
        ])
    }

    private func showNewsCards() {
        // Очищаем стек перед выводом данных.
        newsStack.arrangedSubviews.forEach { view in
            newsStack.removeArrangedSubview(view)
            view.removeFromSuperview()
        }

        // Для каждого объекта из JSON создаём отдельную карточку.
        for item in newsItems {
            let card = makeNewsCard(item: item)
            newsStack.addArrangedSubview(card)
        }
    }

    private func makeNewsCard(item: TaxiNewsItem) -> UIView {
        let card = UIView()
        card.backgroundColor = UIColor(white: 0.98, alpha: 1)
        card.layer.cornerRadius = 14
        card.layer.borderWidth = 1
        card.layer.borderColor = UIColor.systemGray5.cgColor
        card.translatesAutoresizingMaskIntoConstraints = false

        let iconView = UIImageView()
        iconView.image = UIImage(systemName: item.iconSystemName)
        iconView.tintColor = .systemYellow
        iconView.contentMode = .scaleAspectFit
        iconView.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(iconView)

        let categoryLabel = UILabel()
        categoryLabel.text = "\(item.category) • \(item.date)"
        categoryLabel.font = UIFont.systemFont(ofSize: 13, weight: .semibold)
        categoryLabel.textColor = .systemGray
        categoryLabel.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(categoryLabel)

        let titleLabel = UILabel()
        titleLabel.text = item.title
        titleLabel.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        titleLabel.numberOfLines = 0
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(titleLabel)

        let descriptionLabel = UILabel()
        descriptionLabel.text = item.description
        descriptionLabel.font = UIFont.systemFont(ofSize: 14)
        descriptionLabel.textColor = .darkGray
        descriptionLabel.numberOfLines = 0
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(descriptionLabel)

        let typeLabel = UILabel()
        typeLabel.text = "Тип записи: \(item.type)"
        typeLabel.font = UIFont.systemFont(ofSize: 12)
        typeLabel.textColor = .systemGray2
        typeLabel.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(typeLabel)

        NSLayoutConstraint.activate([
            iconView.topAnchor.constraint(equalTo: card.topAnchor, constant: 14),
            iconView.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 14),
            iconView.widthAnchor.constraint(equalToConstant: 32),
            iconView.heightAnchor.constraint(equalToConstant: 32),

            categoryLabel.topAnchor.constraint(equalTo: card.topAnchor, constant: 14),
            categoryLabel.leadingAnchor.constraint(equalTo: iconView.trailingAnchor, constant: 12),
            categoryLabel.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -14),

            titleLabel.topAnchor.constraint(equalTo: categoryLabel.bottomAnchor, constant: 4),
            titleLabel.leadingAnchor.constraint(equalTo: categoryLabel.leadingAnchor),
            titleLabel.trailingAnchor.constraint(equalTo: categoryLabel.trailingAnchor),

            descriptionLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            descriptionLabel.leadingAnchor.constraint(equalTo: categoryLabel.leadingAnchor),
            descriptionLabel.trailingAnchor.constraint(equalTo: categoryLabel.trailingAnchor),

            typeLabel.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 10),
            typeLabel.leadingAnchor.constraint(equalTo: categoryLabel.leadingAnchor),
            typeLabel.trailingAnchor.constraint(equalTo: categoryLabel.trailingAnchor),
            typeLabel.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -14),

            card.heightAnchor.constraint(greaterThanOrEqualToConstant: 130)
        ])

        return card
    }

    private func showError(message: String) {
        let alert = UIAlertController(title: "Ошибка", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "ОК", style: .default))
        present(alert, animated: true)
    }
}
