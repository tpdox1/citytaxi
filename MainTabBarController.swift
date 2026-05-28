import UIKit

class MainTabBarController: UITabBarController {
    override func viewDidLoad() {
        super.viewDidLoad()

        print("✓ MainTabBarController.viewDidLoad called")

        tabBar.backgroundColor = .white
        view.backgroundColor = .white

        let home = HomeViewController()
        let nav = RouteMapViewController()
        let tariffs = TariffsViewController()
        let history = OrdersHistoryViewController()
        let profile = ProfileViewController()

        let homeNav = UINavigationController(rootViewController: home)
        let navNav = UINavigationController(rootViewController: nav)
        let tariffsNav = UINavigationController(rootViewController: tariffs)
        let historyNav = UINavigationController(rootViewController: history)
        let profileNav = UINavigationController(rootViewController: profile)

        // Оставляем 5 основных вкладок. Вкладка "Карта" показывает маршрут через внешний API.
        homeNav.tabBarItem = UITabBarItem(title: "Главная", image: UIImage(systemName: "house.fill"), tag: 0)
        navNav.tabBarItem = UITabBarItem(title: "Карта", image: UIImage(systemName: "map.fill"), tag: 1)
        tariffsNav.tabBarItem = UITabBarItem(title: "Тарифы", image: UIImage(systemName: "car.fill"), tag: 2)
        historyNav.tabBarItem = UITabBarItem(title: "История", image: UIImage(systemName: "clock.fill"), tag: 3)
        profileNav.tabBarItem = UITabBarItem(title: "Профиль", image: UIImage(systemName: "person.crop.circle"), tag: 4)

        viewControllers = [homeNav, navNav, tariffsNav, historyNav, profileNav]
        selectedIndex = 0

        print("✓ MainTabBarController setup complete - \(viewControllers?.count ?? 0) tabs created")
    }
}
