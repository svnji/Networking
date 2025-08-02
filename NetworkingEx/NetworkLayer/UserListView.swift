//
//  UserListView.swift
//  NetworkingEx
//
//  Created by Daddy on 02/08/2025.
//

import SwiftUI
import Foundation
import Combine


struct UserListView: View {
    @ObservedObject var viewModel: UserListViewModel
    
    var body: some View {
        NavigationView {
            VStack {
                if let errorMessage = viewModel.errorMessage {
                    ErrorBanner(message: errorMessage){
                        viewModel.errorMessage = nil
                    }
                }
                
                if viewModel.isLoading {
                    ProgressView("Loading Users...")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                }else {
                    List {
                        ForEach(viewModel.users) { user in
                            UserRowView(user: user)
                        }
                    }
                    .refreshable {
                        await viewModel.fetchUsers()
                    }
                }
            }
            .navigationTitle("Users")
        }
        .task {
            await viewModel.fetchUsers()
        }
    }
}


struct UserRowView: View {
    let user: User
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4){
            Text(user.name)
                .font(.headline)
            Text(user.email)
                .font(.subheadline)
                .foregroundColor(.secondary)
            if let phone = user.phone, !phone.isEmpty {
                Text(phone)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 2)
    }
}

struct ErrorBanner: View {
    let message: String
    let onDismiss: () -> Void
    
    var body: some View {
        HStack {
            Image(systemName: "exclamationmark.triangle")
                .foregroundColor(.white)
            Text(message)
                .foregroundColor(.white)
                .font(.body)
            Spacer()
            Button("Dismiss") {
                onDismiss()
            }
            .foregroundColor(.white)
        }
        .padding()
        .background(Color.red)
        .cornerRadius(8)
        .padding(.horizontal)
    }
}


let di = DIContainer.shared
class DIContainer {
    static let shared = DIContainer()
    
    
    lazy var apiConfiguration: APIConfiguration = {
        
        guard let url = URL(string: "https://jsonplaceholder.typicode.com") else {
            fatalError("invalid API URL")
        }
        return DefultAPIConfiguration(baseURL: url, defaultHeaders: [:], timeoutInterval: 30)
    }()
    
    lazy var NetwrokClint: NetworkClientProtocol = {
        NetworkClient(configuration: apiConfiguration)
    }()
    
    lazy var userRepository: UserRepoProtocol = {
        UserRepo(networkClint: NetwrokClint)
    }()
    
    lazy var cartRepo: CartRepoProtocol = {
        CartRepo(networkClint: NetwrokClint)
    }()
    
    func makeUserListViewModel() -> UserListViewModel {
        UserListViewModel(userRepository: userRepository)
    }
    
    private init() {}
}

//#Preview {
//    UserListView()
//}
