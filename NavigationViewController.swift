import UIKit

class NavigationViewController: UIViewController {
    let mapPlaceholder = UIView()
    let routeLabel = UILabel()
    let timeLabel = UILabel()
    let distanceLabel = UILabel()
    let startButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        title = "Навигация"

        // Map placeholder
        mapPlaceholder.backgroundColor = UIColor(white: 0.95, alpha: 1)
        mapPlaceholder.layer.cornerRadius = 10
        mapPlaceholder.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(mapPlaceholder)

        // Draw simple route line using CALayer
        let routeLine = UIView()
        routeLine.backgroundColor = .systemYellow
        routeLine.translatesAutoresizingMaskIntoConstraints = false
        mapPlaceholder.addSubview(routeLine)

        routeLabel.text = "Маршрут построен"
        timeLabel.text = "Время в пути: 18 минут"
        distanceLabel.text = "Расстояние: 7.4 км"
        [routeLabel, timeLabel, distanceLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview($0)
        }

        startButton.setTitle("Начать поездку", for: .normal)
        startButton.backgroundColor = .systemYellow
        startButton.setTitleColor(.black, for: .normal)
        startButton.layer.cornerRadius = 10
        startButton.translatesAutoresizingMaskIntoConstraints = false
        startButton.addTarget(self, action: #selector(startTrip), for: .touchUpInside)
        view.addSubview(startButton)

        let backButton = UIButton(type: .system)
        backButton.setTitle("Назад на главную", for: .normal)
        backButton.translatesAutoresizingMaskIntoConstraints = false
        backButton.addTarget(self, action: #selector(backHome), for: .touchUpInside)
        view.addSubview(backButton)

        NSLayoutConstraint.activate([
            mapPlaceholder.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            mapPlaceholder.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            mapPlaceholder.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            mapPlaceholder.heightAnchor.constraint(equalToConstant: 200),

            routeLine.centerYAnchor.constraint(equalTo: mapPlaceholder.centerYAnchor),
            routeLine.leadingAnchor.constraint(equalTo: mapPlaceholder.leadingAnchor, constant: 16),
            routeLine.trailingAnchor.constraint(equalTo: mapPlaceholder.trailingAnchor, constant: -16),
            routeLine.heightAnchor.constraint(equalToConstant: 6),

            routeLabel.topAnchor.constraint(equalTo: mapPlaceholder.bottomAnchor, constant: 16),
            routeLabel.leadingAnchor.constraint(equalTo: mapPlaceholder.leadingAnchor),

            timeLabel.topAnchor.constraint(equalTo: routeLabel.bottomAnchor, constant: 8),
            timeLabel.leadingAnchor.constraint(equalTo: routeLabel.leadingAnchor),

            distanceLabel.topAnchor.constraint(equalTo: timeLabel.bottomAnchor, constant: 8),
            distanceLabel.leadingAnchor.constraint(equalTo: routeLabel.leadingAnchor),

            startButton.topAnchor.constraint(equalTo: distanceLabel.bottomAnchor, constant: 20),
            startButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            startButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            startButton.heightAnchor.constraint(equalToConstant: 50),

            backButton.topAnchor.constraint(equalTo: startButton.bottomAnchor, constant: 12),
            backButton.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }

    @objc func startTrip() {
        let alert = UIAlertController(title: "Поездка", message: "Поездка началась", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "ОК", style: .default))
        present(alert, animated: true)
    }

    @objc func backHome() {
        tabBarController?.selectedIndex = 0
    }
}
