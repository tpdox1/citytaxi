import Foundation

// Модель заказа такси.
// Используется на экране подтверждения заказа и на экране истории поездок.
struct TaxiOrder {
    let id: String
    let fromAddress: String
    let toAddress: String
    let comment: String
    let date: Date
    let price: Int

    var routeTitle: String {
        return "\(fromAddress) → \(toAddress)"
    }

    var priceText: String {
        return "\(price) ₽"
    }

    var dateText: String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ru_RU")
        formatter.dateFormat = "dd.MM.yyyy HH:mm"
        return formatter.string(from: date)
    }
}
