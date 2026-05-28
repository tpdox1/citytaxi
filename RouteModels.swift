import Foundation
import CoreLocation

// Точка маршрута: название места и его координаты.
// Координаты используются для запроса во внешний API маршрутов и для показа на карте.
struct RoutePoint {
    let title: String
    let latitude: Double
    let longitude: Double

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}

// Учебный маршрут для приложения CityTaxi.
// В реальном приложении точки могли бы приходить от пользователя или сервера.
struct TaxiRoute {
    let id: String
    let title: String
    let start: RoutePoint
    let end: RoutePoint

    var subtitle: String {
        "\(start.title) → \(end.title)"
    }
}

// Результат построения маршрута.
// Эти данные приходят из REST API OSRM и затем отображаются на экране карты.
struct RouteInfo {
    let route: TaxiRoute
    let distanceMeters: Double
    let durationSeconds: Double
    let coordinates: [CLLocationCoordinate2D]

    var distanceText: String {
        let kilometers = distanceMeters / 1000
        return String(format: "%.1f км", kilometers)
    }

    var durationText: String {
        let minutes = Int(durationSeconds / 60)
        return "\(minutes) мин"
    }
}
