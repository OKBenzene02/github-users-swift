//
//  GitHubInteractor.swift
//  github_users
//
//  Created by Liyakhat Yousuf Mogal on 19/08/25.
//

import Foundation
import Alamofire

class GitHubInteractor: PresenterToInteractorProtocol {
    var presenter: InteractorToPresenterProtocol?
    
    func fetchUsers() {
        AF.request(githubUsersURL).responseDecodable(of: [GithubUserDetailModel].self) { [weak self] res in
                switch res.result {
                case .success(let users):
                    self?.presenter?.fetchUsersSuccess(users: users)
                case .failure(let error):
                    self?.presenter?.fetchUsersFailed()
                }
            }
    }
    
    func fetchUserProfile(username: String) {
        let url = URL(string: "https://api.github.com/users/\(username)")!
        
        AF.request(url).responseDecodable(of: GithubUserProfileModel.self) { [weak self] res in
            switch res.result {
            case .success(let profile):
                self?.presenter?.fetchUserProfileSuccess(profile: profile)
            case .failure(let error):
                self?.presenter?.fetchUserProfileFailed()
            }
        }
    }
}
