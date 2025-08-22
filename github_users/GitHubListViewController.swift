//
//  ViewController.swift
//  github_users
//
//  Created by Liyakhat Yousuf Mogal on 19/08/25.
//

import UIKit

class GitHubListViewController: UIViewController {
    
    @IBOutlet weak var tableView: UITableView!
    
    var presenter: ViewToPresenterProtocol?
    private var users: [GithubUserDetailModel] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "GitHub users"
        tableView.dataSource = self
        tableView.delegate = self
        presenter?.startFetchingUsers()
    }
}

extension GitHubListViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return users.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "GitHubUserCell", for: indexPath) as? GitHubUserCell else {
                    return UITableViewCell()
        }
        
        let user = users[indexPath.row]
        cell.userId.text = "\(user.id)"
        cell.userName.text = user.login
        
        // Load avatar image (basic approach using URLSession, you can switch to SDWebImage/Kingfisher)
        if let url = URL(string: user.avatarURL) {
            URLSession.shared.dataTask(with: url) { data, _, _ in
                if let data = data {
                    DispatchQueue.main.async {
                        cell.userProfileImage.image = UIImage(data: data)
                    }
                }
            }.resume()
        }
                
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let user = users[indexPath.row]
        if let navController = navigationController {
            presenter?.router?.navigateToUserDetails(navigationController: navController, username: user.login)
        }
    }
    
}

extension GitHubListViewController: PresenterToViewProtocol {
    func showUserProfile(profile: GithubUserProfileModel) {
        
    }
    
    func showUsers(users: [GithubUserDetailModel]) {
        self.users = users
        DispatchQueue.main.async {
            self.tableView.reloadData()
        }
    }
    
    func showError() {
        let alert = UIAlertController(title: "Error",
                                      message: "Failed to load users.",
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        DispatchQueue.main.async {
            self.present(alert, animated: true)
        }
    }
}

class GitHubUserCell: UITableViewCell {
    
    @IBOutlet weak var userId: UILabel!
    @IBOutlet weak var userName: UILabel!
    @IBOutlet weak var userProfileImage: UIImageView!
    
}
