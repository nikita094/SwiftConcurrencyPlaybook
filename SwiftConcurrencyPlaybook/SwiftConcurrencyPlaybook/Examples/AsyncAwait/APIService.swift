//
//  APIService.swift
//  SwiftConcurrencyPlaybook
//
//  Created by Nikita Kothadiya on 19/07/26.
//

import Foundation

protocol APIServiceProtocol {
    func fetchUser() async throws -> User
}

final class APIService: APIServiceProtocol {

    func fetchUser() async throws -> User {

        guard let url = URL(string: "https://jsonplaceholder.typicode.com/users/1") else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let response = response as? HTTPURLResponse,
              response.statusCode == 200 else {

            throw URLError(.badServerResponse)

        }

        return try JSONDecoder().decode(User.self, from: data)

    }

}
