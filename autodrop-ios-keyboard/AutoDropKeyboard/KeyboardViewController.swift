import UIKit

final class KeyboardViewController: UIInputViewController {
    private let statusLabel = UILabel()
    private let toggle = UISwitch()
    private let keyRows = ["QWERTYUIOP", "ASDFGHJKL", "ZXCVBNM"]
    private var isAutoDropOn = true

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(red: 0.12, green: 0.13, blue: 0.16, alpha: 1)
        buildKeyboard()
    }

    private func buildKeyboard() {
        let header = UIStackView()
        header.axis = .horizontal
        header.alignment = .center
        header.distribution = .equalSpacing
        header.translatesAutoresizingMaskIntoConstraints = false

        let title = UILabel()
        title.text = "AUTODROP"
        title.textColor = .white
        title.font = .boldSystemFont(ofSize: 13)

        statusLabel.text = "ON"
        statusLabel.textColor = .systemGreen
        statusLabel.font = .boldSystemFont(ofSize: 12)

        toggle.isOn = true
        toggle.onTintColor = .systemGreen
        toggle.addTarget(self, action: #selector(toggleChanged), for: .valueChanged)

        let right = UIStackView(arrangedSubviews: [statusLabel, toggle])
        right.axis = .horizontal
        right.spacing = 8
        header.addArrangedSubview(title)
        header.addArrangedSubview(right)
        view.addSubview(header)

        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 8
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)

        for row in keyRows {
            let rowStack = UIStackView()
            rowStack.axis = .horizontal
            rowStack.distribution = .fillEqually
            rowStack.spacing = 5
            for character in row {
                rowStack.addArrangedSubview(makeKey(String(character)))
            }
            stack.addArrangedSubview(rowStack)
        }

        let bottom = UIStackView()
        bottom.axis = .horizontal
        bottom.distribution = .fillEqually
        bottom.spacing = 5
        bottom.addArrangedSubview(makeKey("⌫", action: #selector(backspace)))
        bottom.addArrangedSubview(makeKey("SPACE", action: #selector(space)))
        bottom.addArrangedSubview(makeKey("↵", action: #selector(returnKey)))
        bottom.addArrangedSubview(makeKey("🌐", action: #selector(nextKeyboard)))
        stack.addArrangedSubview(bottom)

        NSLayoutConstraint.activate([
            header.topAnchor.constraint(equalTo: view.topAnchor, constant: 8),
            header.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 12),
            header.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -12),
            stack.topAnchor.constraint(equalTo: header.bottomAnchor, constant: 10),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 5),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -5),
            stack.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -8),
            view.heightAnchor.constraint(equalToConstant: 245)
        ])
    }

    private func makeKey(_ title: String, action: Selector? = nil) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: title == "SPACE" ? 12 : 18, weight: .medium)
        button.backgroundColor = UIColor(red: 0.25, green: 0.27, blue: 0.32, alpha: 1)
        button.layer.cornerRadius = 6
        button.heightAnchor.constraint(equalToConstant: 42).isActive = true
        if let action {
            button.addTarget(self, action: action, for: .touchUpInside)
        } else {
            button.addTarget(self, action: #selector(letterPressed(_:)), for: .touchUpInside)
            button.accessibilityIdentifier = title
        }
        return button
    }

    @objc private func letterPressed(_ sender: UIButton) {
        guard isAutoDropOn, let value = sender.accessibilityIdentifier else { return }
        textDocumentProxy.insertText(value.lowercased())
    }

    @objc private func backspace() {
        guard isAutoDropOn else { return }
        textDocumentProxy.deleteBackward()
    }

    @objc private func space() {
        guard isAutoDropOn else { return }
        textDocumentProxy.insertText(" ")
    }

    @objc private func returnKey() {
        guard isAutoDropOn else { return }
        textDocumentProxy.insertText("\n")
    }

    @objc private func nextKeyboard() {
        advanceToNextInputMode()
    }

    @objc private func toggleChanged() {
        isAutoDropOn = toggle.isOn
        statusLabel.text = isAutoDropOn ? "ON" : "OFF"
        statusLabel.textColor = isAutoDropOn ? .systemGreen : .systemRed
    }
}
