//
//  GitHubProtocols.swift
//  github_users
//
//  Created by Liyakhat Yousuf Mogal on 19/08/25.
//

import Foundation
import UIKit

protocol ViewToPresenterProtocol {
    var view: PresenterToViewProtocol? {get set}
    var interactor: PresenterToInteractorProtocol? {get set}
    var router: PresenterToRouterProtocol? {get set}
    
    func startFetchingUsers()
    func fetchUserProfile(username: String)
}

protocol PresenterToViewProtocol {
    func showUsers(users: [GithubUserDetailModel])
    func showError()
    
    func showUserProfile(profile: GithubUserProfileModel)
}

protocol PresenterToInteractorProtocol {
    var presenter: InteractorToPresenterProtocol? {get set}
    
    func fetchUsers()
    
    func fetchUserProfile(username: String)
}

protocol PresenterToRouterProtocol {
    static func create() -> GitHubListViewController
    
    func navigateToUserDetails(navigationController: UINavigationController, username: String)
}

protocol InteractorToPresenterProtocol {
    func fetchUsersSuccess(users: [GithubUserDetailModel])
    func fetchUsersFailed()
    
    func fetchUserProfileSuccess(profile: GithubUserProfileModel)
    func fetchUserProfileFailed()
}
