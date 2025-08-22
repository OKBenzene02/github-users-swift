//
//  GitHubUserEntity.swift
//  github_users
//
//  Created by Liyakhat Yousuf Mogal on 19/08/25.
//

import Foundation
import Alamofire

struct GithubUserDetailModel: Codable, Identifiable {
    let id: Int
    let login: String
    let avatarURL: String
    let followersURL: String

    enum CodingKeys: String, CodingKey {
        case id, login
        case avatarURL = "avatar_url"
        case followersURL = "followers_url"
    }
}

struct GithubUserProfileModel: Codable {
    let id: Int
    let login: String
    let avatarURL: String
    let followers: Int
    
    enum CodingKeys: String, CodingKey {
        case id, login, followers
        case avatarURL = "avatar_url"
    }
}
