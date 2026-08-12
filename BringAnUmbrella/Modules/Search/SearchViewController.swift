//
//  ViewController.swift
//  BringAnUmbrella
//
//  Created by Cesar Venzor on 08/08/26.
//

import UIKit

final class SearchViewController: UITableViewController {
    private let presenter: SearchPresenterProtocol
    private var items: [CityViewModel] = []

    private let searchController = UISearchController(searchResultsController: nil)
    private let activityIndicator = UIActivityIndicatorView(style: .medium)
    private let cellReuseID = "CityCell"

    init(presenter: SearchPresenterProtocol) {
        self.presenter = presenter
        super.init(style: .plain)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) is unavailable — this app doesn't use storyboards")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        setUpNavigationBar()
        setUpSearchController()
        setUpTableView()
        presenter.viewDidLoad()
    }

    private func setUpNavigationBar() {
        title = "Bring an Umbrella"
        navigationItem.searchController = searchController
        navigationItem.hidesSearchBarWhenScrolling = false
        navigationItem.rightBarButtonItem = UIBarButtonItem(customView: activityIndicator)
    }

    private func setUpSearchController() {
        searchController.searchResultsUpdater = self
        searchController.obscuresBackgroundDuringPresentation = false
        searchController.searchBar.placeholder = "Search a city"
    }

    private func setUpTableView() {
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: cellReuseID)
        tableView.keyboardDismissMode = .onDrag
    }

    // MARK: - UITableViewDataSource

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        items.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: cellReuseID, for: indexPath)
        let item = items[indexPath.row]
        var config = cell.defaultContentConfiguration()
        config.text = item.name
        config.secondaryText = item.subtitle
        cell.contentConfiguration = config
        return cell
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        presenter.didSelectCity(at: indexPath.row)
    }
}

// MARK: - UISearchResultsUpdating

extension SearchViewController: UISearchResultsUpdating {
    func updateSearchResults(for searchController: UISearchController) {
        presenter.search(query: searchController.searchBar.text ?? "")
    }
}

// MARK: - CitySearchViewProtocol

extension SearchViewController: SearchViewProtocol {
    func showResults(_ items: [CityViewModel]) {
        self.items = items
        tableView.reloadData()
    }

    func showError(_ message: String) {
        let alert = UIAlertController(title: "Error", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    func setLoading(_ isLoading: Bool) {
        isLoading ? activityIndicator.startAnimating() : activityIndicator.stopAnimating()
    }
}
