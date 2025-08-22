//
//  GithubPresentor.swift
//  github_users
//
//  Created by Liyakhat Yousuf Mogal on 21/08/25.
//

class GitHubPresenter: ViewToPresenterProtocol {
    var view: PresenterToViewProtocol?
    var interactor: PresenterToInteractorProtocol?
    var router: PresenterToRouterProtocol?
    
    func startFetchingUsers() {
        interactor?.fetchUsers()
    }
    
    func fetchUserProfile(username: String) {
        interactor?.fetchUserProfile(username: username)
    }
}

extension GitHubPresenter: InteractorToPresenterProtocol {
    func fetchUserProfileSuccess(profile: GithubUserProfileModel) {
        view?.showUserProfile(profile: profile)
    }
    
    func fetchUserProfileFailed() {
        view?.showError()
    }
    
    func fetchUsersSuccess(users: [GithubUserDetailModel]) {
        view?.showUsers(users: users)
    }
    
    func fetchUsersFailed() {
        view?.showError()
    }
    
}
