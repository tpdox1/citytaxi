import Foundation

// Состояния экрана карты.
// ViewController подписывается на эти состояния и обновляет интерфейс.
enum RouteMapState {
    case idle(TaxiRoute)
    case loading(TaxiRoute)
    case success(RouteInfo)
    case error(TaxiRoute, String)
}

// ViewModel для экрана карты.
// Она не содержит UIKit-кода, а управляет состоянием, выбранным маршрутом и обращением к сервису.
final class RouteMapViewModel {
    let routes: [TaxiRoute] = [
        TaxiRoute(
            id: "center_vdnh",
            title: "Центр → ВДНХ",
            start: RoutePoint(title: "Центр Москвы", latitude: 55.7539, longitude: 37.6208),
            end: RoutePoint(title: "ВДНХ", latitude: 55.8298, longitude: 37.6339)
        ),
        TaxiRoute(
            id: "moscow_city_paveletsky",
            title: "Москва-Сити → Павелецкий",
            start: RoutePoint(title: "Москва-Сити", latitude: 55.7498, longitude: 37.5396),
            end: RoutePoint(title: "Павелецкий вокзал", latitude: 55.7298, longitude: 37.6373)
        ),
        TaxiRoute(
            id: "belorussky_svo",
            title: "Белорусский → Шереметьево",
            start: RoutePoint(title: "Белорусский вокзал", latitude: 55.7767, longitude: 37.5835),
            end: RoutePoint(title: "Аэропорт Шереметьево", latitude: 55.9726, longitude: 37.4146)
        )
    ]

    var selectedIndex: Int = 0 {
        didSet {
            onStateChanged?(.idle(selectedRoute))
        }
    }

    var selectedRoute: TaxiRoute {
        routes[selectedIndex]
    }

    var onStateChanged: ((RouteMapState) -> Void)?

    private let service: RouteAPIService

    // Простейшая оптимизация: кэшируем уже построенные маршруты.
    // Если пользователь повторно выбирает тот же маршрут, новый сетевой запрос не выполняется.
    private var routeCache: [String: RouteInfo] = [:]

    init(service: RouteAPIService = .shared) {
        self.service = service
    }

    func loadInitialState() {
        onStateChanged?(.idle(selectedRoute))
    }

    func buildRoute() {
        let route = selectedRoute

        if let cachedRoute = routeCache[route.id] {
            onStateChanged?(.success(cachedRoute))
            return
        }

        onStateChanged?(.loading(route))

        service.fetchRoute(for: route) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let routeInfo):
                    self?.routeCache[route.id] = routeInfo
                    self?.onStateChanged?(.success(routeInfo))
                case .failure(let error):
                    self?.onStateChanged?(.error(route, error.localizedDescription))
                }
            }
        }
    }
}
