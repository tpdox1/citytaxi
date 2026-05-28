import UIKit

class ProfileViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        title = "Профиль"

        let avatar = UIImageView(image: UIImage(systemName: "person.crop.circle.fill"))
        avatar.tintColor = .systemGray
        avatar.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(avatar)

        let nameLabel = UILabel()
        nameLabel.text = "Елизавета"
        nameLabel.font = UIFont.boldSystemFont(ofSize: 20)
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(nameLabel)

        let phoneLabel = UILabel()
        phoneLabel.text = "+7 900 000-00-00"
        phoneLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(phoneLabel)

        let buttons = ["Способы оплаты", "Промокоды", "Поддержка", "Настройки"].map { title -> UIButton in
            let b = UIButton(type: .system)
            b.setTitle(title, for: .normal)
            b.translatesAutoresizingMaskIntoConstraints = false
            b.contentHorizontalAlignment = .left
            b.addTarget(self, action: #selector(optionTapped(_:)), for: .touchUpInside)
            return b
        }

        let stack = UIStackView(arrangedSubviews: buttons)
        stack.axis = .vertical
        stack.spacing = 8
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)

        let logout = UIButton(type: .system)
        logout.setTitle("Выйти", for: .normal)
        logout.backgroundColor = .systemYellow
        logout.setTitleColor(.black, for: .normal)
        logout.layer.cornerRadius = 10
        logout.translatesAutoresizingMaskIntoConstraints = false
        logout.addTarget(self, action: #selector(logoutTapped), for: .touchUpInside)
        view.addSubview(logout)

        NSLayoutConstraint.activate([
            avatar.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            avatar.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            avatar.widthAnchor.constraint(equalToConstant: 80),
            avatar.heightAnchor.constraint(equalToConstant: 80),

            nameLabel.topAnchor.constraint(equalTo: avatar.topAnchor),
            nameLabel.leadingAnchor.constraint(equalTo: avatar.trailingAnchor, constant: 12),

            phoneLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 4),
            phoneLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),

            stack.topAnchor.constraint(equalTo: avatar.bottomAnchor, constant: 24),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),

            logout.topAnchor.constraint(equalTo: stack.bottomAnchor, constant: 24),
            logout.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            logout.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            logout.heightAnchor.constraint(equalToConstant: 50)
        ])
    }

    @objc func optionTapped(_ sender: UIButton) {
        let alert = UIAlertController(title: sender.currentTitle, message: "Раздел временно недоступен", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "ОК", style: .default))
        present(alert, animated: true)
    }

    @objc func logoutTapped() {
        let alert = UIAlertController(title: "Выйти", message: "Вы уверены, что хотите выйти?", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Отмена", style: .cancel))
        alert.addAction(UIAlertAction(title: "Выйти", style: .destructive, handler: { _ in
            // For demo show confirmation
            let ok = UIAlertController(title: "Готово", message: "Вы вышли", preferredStyle: .alert)
            ok.addAction(UIAlertAction(title: "ОК", style: .default))
            self.present(ok, animated: true)
        }))
        present(alert, animated: true)
    }
}
