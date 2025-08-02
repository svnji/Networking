//
//  UserListViewModel.swift
//  NetworkingEx
//
//  Created by Daddy on 02/08/2025.
//

import Foundation
import Combine

class UserListViewModel: ObservableObject {
    @Published var users: [User] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    private let userRepository: UserRepoProtocol
    private var cancellable: Set<AnyCancellable> = []
    
    init(userRepository: UserRepoProtocol) {
        self.userRepository = userRepository
    }
    @MainActor
    func fetchUsers() async {
        isLoading =  true
        errorMessage = nil
        
        do {
            let fetchUsers =  try await userRepository.fetchUsers()
            self.users = fetchUsers
        }catch {
            self.errorMessage = error.localizedDescription
        }
        self.isLoading = false
    }
}
