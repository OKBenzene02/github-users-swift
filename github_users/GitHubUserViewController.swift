//
//  GitHubUserViewController.swift
//  github_users
//
//  Created by Liyakhat Yousuf Mogal on 21/08/25.
//

import UIKit

class GitHubUserViewController: UIViewController, PresenterToViewProtocol {
    
    
    @IBOutlet weak var userFollowerCount: UILabel!
    @IBOutlet weak var userName: UILabel!
    @IBOutlet weak var userProfilePic: UIImageView!
    
    var presenter: ViewToPresenterProtocol?
    var username: String?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if let username = username {
            presenter?.fetchUserProfile(username: username)
            self.title = username
        }
    }
    
    func showUsers(users: [GithubUserDetailModel]) { }
            
    func showError() {
        userName.text = "Error loading profile"
    }
    
    func showUserProfile(profile: GithubUserProfileModel) {
        userName.text = profile.login
        userFollowerCount.text = "\(profile.followers)"
        
        if let url = URL(string: profile.avatarURL) {
            DispatchQueue.global().async {
                if let data = try? Data(contentsOf: url) {
                    DispatchQueue.main.async {
                        self.userProfilePic.image = UIImage(data: data)
                    }
                }
            }
        }
    }
}
