//
//  GitHubRouter.swift
//  github_users
//
//  Created by Liyakhat Yousuf Mogal on 21/08/25.
//

import Foundation
import UIKit

class GitHubRouter: PresenterToRouterProtocol {
    
    static var mainstoryboard = UIStoryboard(name: "Main", bundle: .main)
    
    static func create() -> GitHubListViewController {
        let githubView = mainstoryboard.instantiateViewController(withIdentifier: "GitHubListViewController") as! GitHubListViewController
        
        var presenter: ViewToPresenterProtocol & InteractorToPresenterProtocol = GitHubPresenter()
        var interactor: PresenterToInteractorProtocol = GitHubInteractor()
        var router: PresenterToRouterProtocol = GitHubRouter()
        
        githubView.presenter = presenter
        presenter.view = githubView
        presenter.router = router
        presenter.interactor = interactor
        interactor.presenter = presenter
        
        return githubView
    }
    
    func navigateToUserDetails(navigationController: UINavigationController, username: String) {
        let vc = GitHubRouter.mainstoryboard.instantiateViewController(withIdentifier: "GitHubUserViewController") as! GitHubUserViewController
        
        var presenter: ViewToPresenterProtocol & InteractorToPresenterProtocol = GitHubPresenter()
        var interactor: PresenterToInteractorProtocol = GitHubInteractor()
        var router: PresenterToRouterProtocol = GitHubRouter()
        
        vc.presenter = presenter
        presenter.view = vc
        presenter.router = router
        presenter.interactor = interactor
        interactor.presenter = presenter
        
        vc.username = username
        
        navigationController.present(vc, animated: true)
    }
}

