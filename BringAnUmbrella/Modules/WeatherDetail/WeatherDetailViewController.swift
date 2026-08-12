//
//  WeatherDetailViewController.swift
//  BringAnUmbrella
//
//  Created by Cesar Venzor on 11/08/26.
//

import UIKit

final class WeatherDetailViewController: UIViewController {
    private let presenter: WeatherDetailPresenterProtocol

    private let currentSymbolImageView = UIImageView()
    private let currentTemperatureLabel = UILabel()
    private let currentConditionLabel = UILabel()
    private let tableView = UITableView(frame: .zero, style: .plain)
    private let activityIndicator = UIActivityIndicatorView(style: .large)

    private var dailyItems: [DailyForecastViewModel] = []
    private let cellReuseID = "DailyCell"

    init(presenter: WeatherDetailPresenterProtocol) {
        self.presenter = presenter
        super.init(nibName: nil, bundle: nil)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) is unavailable — this app doesn't use storyboards")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setUpTableView()
        setUpHeader()
        setUpActivityIndicator()
        presenter.viewDidLoad()
    }

    private func setUpTableView() {
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.dataSource = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: cellReuseID)
        tableView.rowHeight = 44
        view.addSubview(tableView)
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }

    private func setUpHeader() {
        currentSymbolImageView.contentMode = .scaleAspectFit
        currentSymbolImageView.tintColor = .label
        currentTemperatureLabel.font = .systemFont(ofSize: 56, weight: .thin)
        currentConditionLabel.font = .preferredFont(forTextStyle: .headline)
        currentConditionLabel.textColor = .secondaryLabel

        let stack = UIStackView(arrangedSubviews: [currentSymbolImageView, currentTemperatureLabel, currentConditionLabel])
        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = 8
        stack.translatesAutoresizingMaskIntoConstraints = false

        let header = UIView(frame: CGRect(x: 0, y: 0, width: view.bounds.width, height: 180))
        header.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: header.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: header.centerYAnchor),
            currentSymbolImageView.heightAnchor.constraint(equalToConstant: 44)
        ])
        tableView.tableHeaderView = header
    }

    private func setUpActivityIndicator() {
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(activityIndicator)
        NSLayoutConstraint.activate([
            activityIndicator.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
}

extension WeatherDetailViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        dailyItems.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: cellReuseID, for: indexPath)
        let item = dailyItems[indexPath.row]
        var config = cell.defaultContentConfiguration()
        config.text = item.dayLabel
        config.secondaryText = item.highLow
        config.image = UIImage(systemName: item.symbolName)
        cell.contentConfiguration = config
        return cell
    }
}

extension WeatherDetailViewController: WeatherDetailViewProtocol {
    func show(_ viewModel: WeatherDetailViewModel) {
        title = viewModel.cityName
        currentTemperatureLabel.text = viewModel.currentTemperature
        currentConditionLabel.text = viewModel.currentConditionText
        currentSymbolImageView.image = UIImage(systemName: viewModel.currentSymbolName)
        dailyItems = viewModel.dailyItems
        tableView.reloadData()
    }

    func showError(_ message: String) {
        let alert = UIAlertController(title: "Error", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    func setLoading(_ isLoading: Bool) {
        isLoading ? activityIndicator.startAnimating() : activityIndicator.stopAnimating()
        tableView.isHidden = isLoading
    }
}
