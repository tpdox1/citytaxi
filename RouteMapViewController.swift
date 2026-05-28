import UIKit
import MapKit

// Экран карты маршрута.
// Использует MapKit для отображения карты и внешний REST API OSRM для получения маршрута.
final class RouteMapViewController: UIViewController, MKMapViewDelegate {
    private let viewModel = RouteMapViewModel()

    private let titleLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let routeControl = UISegmentedControl()
    private let selectedRouteLabel = UILabel()
    private let buildButton = UIButton(type: .system)
    private let statusLabel = UILabel()
    private let mapView = MKMapView()
    private let activityIndicator = UIActivityIndicatorView(style: .large)

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        title = "Карта"

        setupUI()
        setupLayout()
        bindViewModel()
        viewModel.loadInitialState()
    }

    private func setupUI() {
        titleLabel.text = "Карта маршрута"
        titleLabel.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        titleLabel.numberOfLines = 0
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(titleLabel)

        descriptionLabel.text = "Выберите учебный маршрут. Приложение отправит запрос во внешний REST API и построит маршрут на карте."
        descriptionLabel.font = UIFont.systemFont(ofSize: 14)
        descriptionLabel.textColor = .darkGray
        descriptionLabel.numberOfLines = 0
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(descriptionLabel)

        for (index, route) in viewModel.routes.enumerated() {
            routeControl.insertSegment(withTitle: route.title, at: index, animated: false)
        }
        routeControl.selectedSegmentIndex = viewModel.selectedIndex
        routeControl.translatesAutoresizingMaskIntoConstraints = false
        routeControl.addTarget(self, action: #selector(routeChanged), for: .valueChanged)
        view.addSubview(routeControl)

        selectedRouteLabel.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        selectedRouteLabel.textColor = .darkGray
        selectedRouteLabel.numberOfLines = 0
        selectedRouteLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(selectedRouteLabel)

        buildButton.setTitle("Построить маршрут", for: .normal)
        buildButton.backgroundColor = .systemYellow
        buildButton.setTitleColor(.black, for: .normal)
        buildButton.layer.cornerRadius = 10
        buildButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        buildButton.translatesAutoresizingMaskIntoConstraints = false
        buildButton.addTarget(self, action: #selector(buildRouteTapped), for: .touchUpInside)
        view.addSubview(buildButton)

        statusLabel.text = "Маршрут ещё не построен."
        statusLabel.font = UIFont.systemFont(ofSize: 14)
        statusLabel.textColor = .gray
        statusLabel.numberOfLines = 0
        statusLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(statusLabel)

        mapView.delegate = self
        mapView.layer.cornerRadius = 16
        mapView.clipsToBounds = true
        mapView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(mapView)

        activityIndicator.hidesWhenStopped = true
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(activityIndicator)
    }

    private func setupLayout() {
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),

            descriptionLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            descriptionLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            descriptionLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),

            routeControl.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 14),
            routeControl.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            routeControl.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
            routeControl.heightAnchor.constraint(equalToConstant: 36),

            selectedRouteLabel.topAnchor.constraint(equalTo: routeControl.bottomAnchor, constant: 10),
            selectedRouteLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            selectedRouteLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),

            buildButton.topAnchor.constraint(equalTo: selectedRouteLabel.bottomAnchor, constant: 12),
            buildButton.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            buildButton.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
            buildButton.heightAnchor.constraint(equalToConstant: 46),

            statusLabel.topAnchor.constraint(equalTo: buildButton.bottomAnchor, constant: 10),
            statusLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            statusLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),

            mapView.topAnchor.constraint(equalTo: statusLabel.bottomAnchor, constant: 12),
            mapView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            mapView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            mapView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -16),

            activityIndicator.centerXAnchor.constraint(equalTo: mapView.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: mapView.centerYAnchor)
        ])
    }

    private func bindViewModel() {
        viewModel.onStateChanged = { [weak self] state in
            self?.render(state: state)
        }
    }

    private func render(state: RouteMapState) {
        switch state {
        case .idle(let route):
            activityIndicator.stopAnimating()
            buildButton.isEnabled = true
            selectedRouteLabel.text = route.subtitle
            statusLabel.text = "Нажмите кнопку, чтобы отправить запрос в API и построить маршрут."
            showEndpoints(for: route)

        case .loading(let route):
            selectedRouteLabel.text = route.subtitle
            statusLabel.text = "Загрузка маршрута из API..."
            buildButton.isEnabled = false
            activityIndicator.startAnimating()

        case .success(let routeInfo):
            activityIndicator.stopAnimating()
            buildButton.isEnabled = true
            selectedRouteLabel.text = routeInfo.route.subtitle
            statusLabel.text = "Маршрут построен: \(routeInfo.distanceText), примерное время — \(routeInfo.durationText)."
            showRoute(routeInfo)

        case .error(let route, let message):
            activityIndicator.stopAnimating()
            buildButton.isEnabled = true
            selectedRouteLabel.text = route.subtitle
            statusLabel.text = "Ошибка загрузки маршрута."
            showEndpoints(for: route)
            showError(message)
        }
    }

    // MARK: - Actions

    @objc private func routeChanged() {
        viewModel.selectedIndex = routeControl.selectedSegmentIndex
    }

    @objc private func buildRouteTapped() {
        viewModel.buildRoute()
    }

    // MARK: - Map helpers

    private func showEndpoints(for route: TaxiRoute) {
        clearMap()

        let startAnnotation = MKPointAnnotation()
        startAnnotation.title = route.start.title
        startAnnotation.coordinate = route.start.coordinate

        let endAnnotation = MKPointAnnotation()
        endAnnotation.title = route.end.title
        endAnnotation.coordinate = route.end.coordinate

        mapView.addAnnotations([startAnnotation, endAnnotation])
        focusMap(on: [route.start.coordinate, route.end.coordinate])
    }

    private func showRoute(_ routeInfo: RouteInfo) {
        clearMap()

        let startAnnotation = MKPointAnnotation()
        startAnnotation.title = routeInfo.route.start.title
        startAnnotation.coordinate = routeInfo.route.start.coordinate

        let endAnnotation = MKPointAnnotation()
        endAnnotation.title = routeInfo.route.end.title
        endAnnotation.coordinate = routeInfo.route.end.coordinate

        mapView.addAnnotations([startAnnotation, endAnnotation])

        var coordinates = routeInfo.coordinates
        let polyline = MKPolyline(coordinates: &coordinates, count: coordinates.count)
        mapView.addOverlay(polyline)

        mapView.setVisibleMapRect(
            polyline.boundingMapRect,
            edgePadding: UIEdgeInsets(top: 40, left: 30, bottom: 40, right: 30),
            animated: true
        )
    }

    private func focusMap(on coordinates: [CLLocationCoordinate2D]) {
        guard let first = coordinates.first else { return }

        var mapRect = MKMapRect(
            x: MKMapPoint(first).x,
            y: MKMapPoint(first).y,
            width: 1,
            height: 1
        )

        for coordinate in coordinates.dropFirst() {
            let point = MKMapPoint(coordinate)
            let rect = MKMapRect(x: point.x, y: point.y, width: 1, height: 1)
            mapRect = mapRect.union(rect)
        }

        mapView.setVisibleMapRect(
            mapRect,
            edgePadding: UIEdgeInsets(top: 80, left: 60, bottom: 80, right: 60),
            animated: true
        )
    }

    private func clearMap() {
        mapView.removeOverlays(mapView.overlays)
        mapView.removeAnnotations(mapView.annotations)
    }

    private func showError(_ message: String) {
        let alert = UIAlertController(
            title: "Не удалось построить маршрут",
            message: message,
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "ОК", style: .default))
        present(alert, animated: true)
    }

    // MARK: - MKMapViewDelegate

    func mapView(_ mapView: MKMapView, rendererFor overlay: MKOverlay) -> MKOverlayRenderer {
        if let polyline = overlay as? MKPolyline {
            let renderer = MKPolylineRenderer(polyline: polyline)
            renderer.strokeColor = .systemYellow
            renderer.lineWidth = 5
            return renderer
        }

        return MKOverlayRenderer(overlay: overlay)
    }
}
