//
//  NetworkingExApp.swift
//  NetworkingEx
//
//  Created by Daddy on 02/08/2025.
//

import SwiftUI

@main
struct NetworkingExApp: App {
    var body: some Scene {
        WindowGroup {
            UserListView(viewModel: DIContainer.shared.makeUserListViewModel())
        }
    }
}
