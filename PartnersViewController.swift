import UIKit

// Модель сайта-партнёра. Хранит данные, которые будут показаны в карточке.
struct PartnerSite {
    let title: String
    let description: String
    let urlString: String
}

class PartnersViewController: UIViewController {
    // MARK: - Data

    private let themes = ["Кафе", "Отели", "Аэропорты", "Развлечения", "Магазины"]

    private let partnerSites: [String: [PartnerSite]] = [
        "Кафе": [
            PartnerSite(title: "Яндекс Еда", description: "Сервис доставки еды и поиска кафе рядом.", urlString: "https://eda.yandex.ru"),
            PartnerSite(title: "2ГИС", description: "Карты, организации, кафе и отзывы пользователей.", urlString: "https://2gis.ru"),
            PartnerSite(title: "Яндекс Карты", description: "Поиск заведений, маршрутов и мест рядом с поездкой.", urlString: "https://yandex.ru/maps")
        ],
        "Отели": [
            PartnerSite(title: "Ostrovok", description: "Поиск и бронирование отелей для поездки.", urlString: "https://ostrovok.ru"),
            PartnerSite(title: "Яндекс Путешествия", description: "Отели, билеты и полезные сервисы для путешествий.", urlString: "https://travel.yandex.ru"),
            PartnerSite(title: "Tripadvisor", description: "Отзывы о гостиницах, ресторанах и достопримечательностях.", urlString: "https://www.tripadvisor.com")
        ],
        "Аэропорты": [
            PartnerSite(title: "Шереметьево", description: "Официальный сайт аэропорта Шереметьево.", urlString: "https://www.svo.aero"),
            PartnerSite(title: "Домодедово", description: "Официальный сайт аэропорта Домодедово.", urlString: "https://www.dme.ru"),
            PartnerSite(title: "Внуково", description: "Официальный сайт аэропорта Внуково.", urlString: "https://www.vnukovo.ru")
        ],
        "Развлечения": [
            PartnerSite(title: "Афиша", description: "Мероприятия, кино, концерты и городские события.", urlString: "https://www.afisha.ru"),
            PartnerSite(title: "Яндекс Афиша", description: "Билеты и события рядом с пользователем.", urlString: "https://afisha.yandex.ru"),
            PartnerSite(title: "KudaGo", description: "Идеи для прогулок, отдыха и развлечений.", urlString: "https://kudago.com")
        ],
        "Магазины": [
            PartnerSite(title: "Ozon", description: "Интернет-магазин для покупки товаров в дороге и дома.", urlString: "https://www.ozon.ru"),
            PartnerSite(title: "Wildberries", description: "Маркетплейс с одеждой, техникой и товарами для дома.", urlString: "https://www.wildberries.ru"),
            PartnerSite(title: "Яндекс Маркет", description: "Поиск и сравнение товаров в разных магазинах.", urlString: "https://market.yandex.ru")
        ]
    ]

    // MARK: - UI

    private let titleLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let themeControl = UISegmentedControl()
    private let showButton = UIButton(type: .system)
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    private let sitesStack = UIStackView()

    private var currentSites: [PartnerSite] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        title = "Партнёры"

        setupUI()
        setupLayout()
    }

    private func setupUI() {
        titleLabel.text = "Партнёры по маршруту"
        titleLabel.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        titleLabel.numberOfLines = 0
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(titleLabel)

        descriptionLabel.text = "Выберите тематику, и приложение покажет полезные сайты рядом с вашей поездкой."
        descriptionLabel.font = UIFont.systemFont(ofSize: 15)
        descriptionLabel.textColor = .darkGray
        descriptionLabel.numberOfLines = 0
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(descriptionLabel)

        for (index, theme) in themes.enumerated() {
            themeControl.insertSegment(withTitle: theme, at: index, animated: false)
        }
        themeControl.selectedSegmentIndex = 0
        themeControl.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(themeControl)

        showButton.setTitle("Показать сайты", for: .normal)
        showButton.backgroundColor = .systemYellow
        showButton.setTitleColor(.black, for: .normal)
        showButton.layer.cornerRadius = 10
        showButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        showButton.translatesAutoresizingMaskIntoConstraints = false
        showButton.addTarget(self, action: #selector(showSitesTapped), for: .touchUpInside)
        view.addSubview(showButton)

        scrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)

        contentView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(contentView)

        sitesStack.axis = .vertical
        sitesStack.spacing = 12
        sitesStack.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(sitesStack)
    }

    private func setupLayout() {
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),

            descriptionLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            descriptionLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            descriptionLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),

            themeControl.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 16),
            themeControl.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            themeControl.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
            themeControl.heightAnchor.constraint(equalToConstant: 36),

            showButton.topAnchor.constraint(equalTo: themeControl.bottomAnchor, constant: 16),
            showButton.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            showButton.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
            showButton.heightAnchor.constraint(equalToConstant: 48),

            scrollView.topAnchor.constraint(equalTo: showButton.bottomAnchor, constant: 16),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),

            contentView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor),

            sitesStack.topAnchor.constraint(equalTo: contentView.topAnchor),
            sitesStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            sitesStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            sitesStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -16)
        ])
    }

    // MARK: - Actions

    @objc private func showSitesTapped() {
        let selectedTheme = themes[themeControl.selectedSegmentIndex]
        let sites = partnerSites[selectedTheme] ?? []

        currentSites = Array(sites.shuffled().prefix(3))

        sitesStack.arrangedSubviews.forEach { view in
            sitesStack.removeArrangedSubview(view)
            view.removeFromSuperview()
        }

        for (index, site) in currentSites.enumerated() {
            let card = makeSiteCard(site: site, index: index)
            sitesStack.addArrangedSubview(card)
        }
    }

    @objc private func openSiteTapped(_ sender: UIButton) {
        let site = currentSites[sender.tag]
        let webVC = WebViewController(siteTitle: site.title, urlString: site.urlString)
        navigationController?.pushViewController(webVC, animated: true)
    }

    private func makeSiteCard(site: PartnerSite, index: Int) -> UIView {
        let card = UIView()
        card.backgroundColor = UIColor(white: 0.98, alpha: 1)
        card.layer.cornerRadius = 12
        card.layer.borderWidth = 1
        card.layer.borderColor = UIColor.systemGray5.cgColor
        card.translatesAutoresizingMaskIntoConstraints = false

        let nameLabel = UILabel()
        nameLabel.text = site.title
        nameLabel.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(nameLabel)

        let descriptionLabel = UILabel()
        descriptionLabel.text = site.description
        descriptionLabel.font = UIFont.systemFont(ofSize: 14)
        descriptionLabel.textColor = .darkGray
        descriptionLabel.numberOfLines = 0
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(descriptionLabel)

        let openButton = UIButton(type: .system)
        openButton.setTitle("Открыть", for: .normal)
        openButton.backgroundColor = .systemYellow
        openButton.setTitleColor(.black, for: .normal)
        openButton.layer.cornerRadius = 8
        openButton.tag = index
        openButton.translatesAutoresizingMaskIntoConstraints = false
        openButton.addTarget(self, action: #selector(openSiteTapped(_:)), for: .touchUpInside)
        card.addSubview(openButton)

        NSLayoutConstraint.activate([
            nameLabel.topAnchor.constraint(equalTo: card.topAnchor, constant: 12),
            nameLabel.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 12),
            nameLabel.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -12),

            descriptionLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 6),
            descriptionLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            descriptionLabel.trailingAnchor.constraint(equalTo: nameLabel.trailingAnchor),

            openButton.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 12),
            openButton.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            openButton.trailingAnchor.constraint(equalTo: nameLabel.trailingAnchor),
            openButton.heightAnchor.constraint(equalToConstant: 40),
            openButton.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -12),

            card.heightAnchor.constraint(greaterThanOrEqualToConstant: 120)
        ])

        return card
    }
}
