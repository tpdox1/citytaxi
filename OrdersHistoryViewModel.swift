import Foundation

// ViewModel для экрана истории поездок.
// Контроллер не обращается к Core Data напрямую, а получает готовый массив заказов.
final class OrdersHistoryViewModel {
    private let storage: OrderStorageService
    private(set) var orders: [TaxiOrder] = []

    init(storage: OrderStorageService = .shared) {
        self.storage = storage
    }

    func loadOrders() {
        orders = storage.fetchOrders()
    }

    func clearOrders() {
        storage.deleteAllOrders()
        loadOrders()
    }

    var isEmpty: Bool {
        return orders.isEmpty
    }
}
