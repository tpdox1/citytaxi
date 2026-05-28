import Foundation
import CoreLocation

// Сервис сетевого слоя.
// Отвечает только за клиент-серверное взаимодействие: формирует URL,
// отправляет GET-запрос и преобразует JSON-ответ в модель RouteInfo.
final class RouteAPIService {
    static let shared = RouteAPIService()

    private init() {}

    func fetchRoute(for route: TaxiRoute, completion: @escaping (Result<RouteInfo, Error>) -> Void) {
        let start = route.start
        let end = route.end

        // OSRM ждёт координаты в порядке longitude,latitude.
        let urlString = "https://router.project-osrm.org/route/v1/driving/\(start.longitude),\(start.latitude);\(end.longitude),\(end.latitude)?overview=full&geometries=geojson"

        guard let url = URL(string: urlString) else {
            completion(.failure(RouteAPIError.badURL))
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            if let httpResponse = response as? HTTPURLResponse,
               !(200...299).contains(httpResponse.statusCode) {
                completion(.failure(RouteAPIError.serverError))
                return
            }

            guard let data = data else {
                completion(.failure(RouteAPIError.emptyData))
                return
            }

            do {
                let decoded = try JSONDecoder().decode(OSRMResponse.self, from: data)

                guard decoded.code == "Ok", let firstRoute = decoded.routes.first else {
                    completion(.failure(RouteAPIError.routeNotFound))
                    return
                }

                // В GeoJSON координаты тоже приходят в порядке [longitude, latitude].
                let coordinates = firstRoute.geometry.coordinates.compactMap { pair -> CLLocationCoordinate2D? in
                    guard pair.count >= 2 else { return nil }
                    return CLLocationCoordinate2D(latitude: pair[1], longitude: pair[0])
                }

                guard !coordinates.isEmpty else {
                    completion(.failure(RouteAPIError.routeNotFound))
                    return
                }

                let routeInfo = RouteInfo(
                    route: route,
                    distanceMeters: firstRoute.distance,
                    durationSeconds: firstRoute.duration,
                    coordinates: coordinates
                )

                completion(.success(routeInfo))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }
}

// MARK: - DTO для JSON-ответа OSRM

private struct OSRMResponse: Decodable {
    let code: String
    let routes: [OSRMRoute]
}

private struct OSRMRoute: Decodable {
    let distance: Double
    let duration: Double
    let geometry: OSRMGeometry
}

private struct OSRMGeometry: Decodable {
    let coordinates: [[Double]]
}

enum RouteAPIError: LocalizedError {
    case badURL
    case serverError
    case emptyData
    case routeNotFound

    var errorDescription: String? {
        switch self {
        case .badURL:
            return "Не удалось сформировать адрес запроса."
        case .serverError:
            return "Сервер маршрутов вернул ошибку."
        case .emptyData:
            return "Сервер не вернул данные."
        case .routeNotFound:
            return "Маршрут не найден."
        }
    }
}
