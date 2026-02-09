import SwiftUI

@main
struct IPhoneStarterApp: App {
    @StateObject private var viewModel = PostListViewModel()

    var body: some Scene {
        WindowGroup {
            NavigationStack {
                PostListView(viewModel: viewModel)
            }
        }
    }
}
