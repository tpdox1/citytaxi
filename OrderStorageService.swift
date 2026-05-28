import Foundation
import CoreData

// Сервис локального хранения заказов.
// Для курсового проекта используется Core Data — встроенный фреймворк iOS.
// Core Data сохраняет данные в локальное хранилище приложения и позволяет
// восстанавливать историю заказов после перезапуска.
final class OrderStorageService {
    static let shared = OrderStorageService()

    private static let entityName = "TaxiOrderEntity"
    private let container: NSPersistentContainer

    private init() {
        // Модель Core Data создаётся программно, поэтому отдельный .xcdatamodeld файл не нужен.
        let model = NSManagedObjectModel()

        let entity = NSEntityDescription()
        entity.name = OrderStorageService.entityName
        entity.managedObjectClassName = NSStringFromClass(NSManagedObject.self)

        entity.properties = [
            OrderStorageService.makeAttribute(name: "id", type: .stringAttributeType),
            OrderStorageService.makeAttribute(name: "fromAddress", type: .stringAttributeType),
            OrderStorageService.makeAttribute(name: "toAddress", type: .stringAttributeType),
            OrderStorageService.makeAttribute(name: "comment", type: .stringAttributeType),
            OrderStorageService.makeAttribute(name: "date", type: .dateAttributeType),
            OrderStorageService.makeAttribute(name: "price", type: .integer64AttributeType)
        ]

        model.entities = [entity]

        container = NSPersistentContainer(
            name: "CityTaxiDatabase",
            managedObjectModel: model
        )

        container.loadPersistentStores { _, error in
            if let error = error {
                print("Core Data error: \(error.localizedDescription)")
            }
        }
    }

    private static func makeAttribute(name: String, type: NSAttributeType) -> NSAttributeDescription {
        let attribute = NSAttributeDescription()
        attribute.name = name
        attribute.attributeType = type
        attribute.isOptional = false
        return attribute
    }

    // Сохраняет новый заказ в локальную базу данных.
    func saveOrder(_ order: TaxiOrder) {
        let context = container.viewContext
        let object = NSEntityDescription.insertNewObject(
            forEntityName: OrderStorageService.entityName,
            into: context
        )

        object.setValue(order.id, forKey: "id")
        object.setValue(order.fromAddress, forKey: "fromAddress")
        object.setValue(order.toAddress, forKey: "toAddress")
        object.setValue(order.comment, forKey: "comment")
        object.setValue(order.date, forKey: "date")
        object.setValue(Int64(order.price), forKey: "price")

        do {
            try context.save()
        } catch {
            print("Не удалось сохранить заказ: \(error.localizedDescription)")
        }
    }

    // Загружает все заказы из локальной базы данных.
    func fetchOrders() -> [TaxiOrder] {
        let context = container.viewContext
        let request = NSFetchRequest<NSManagedObject>(
            entityName: OrderStorageService.entityName
        )

        request.sortDescriptors = [
            NSSortDescriptor(key: "date", ascending: false)
        ]

        do {
            let objects = try context.fetch(request)

            return objects.compactMap { object in
                guard
                    let id = object.value(forKey: "id") as? String,
                    let fromAddress = object.value(forKey: "fromAddress") as? String,
                    let toAddress = object.value(forKey: "toAddress") as? String,
                    let comment = object.value(forKey: "comment") as? String,
                    let date = object.value(forKey: "date") as? Date
                else {
                    return nil
                }

                let priceNumber = object.value(forKey: "price") as? NSNumber

                return TaxiOrder(
                    id: id,
                    fromAddress: fromAddress,
                    toAddress: toAddress,
                    comment: comment,
                    date: date,
                    price: priceNumber?.intValue ?? 0
                )
            }
        } catch {
            print("Не удалось загрузить заказы: \(error.localizedDescription)")
            return []
        }
    }

    // Очищает историю заказов. Используется для демонстрации работы состояния empty.
    func deleteAllOrders() {
        let context = container.viewContext
        let request = NSFetchRequest<NSFetchRequestResult>(
            entityName: OrderStorageService.entityName
        )
        let deleteRequest = NSBatchDeleteRequest(fetchRequest: request)

        do {
            try context.execute(deleteRequest)
            try context.save()
        } catch {
            print("Не удалось очистить историю: \(error.localizedDescription)")
        }
    }
}
