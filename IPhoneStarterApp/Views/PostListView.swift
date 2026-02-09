import SwiftUI

struct PostListView: View {
    @ObservedObject var viewModel: PostListViewModel

    var body: some View {
        Group {
            if viewModel.isLoading && viewModel.posts.isEmpty {
                ProgressView("Loading posts...")
            } else if let errorMessage = viewModel.errorMessage,
                      viewModel.posts.isEmpty {
                ContentUnavailableView(
                    "Something went wrong",
                    systemImage: "wifi.exclamationmark",
                    description: Text(errorMessage)
                )
            } else {
                List(viewModel.posts) { post in
                    NavigationLink {
                        PostDetailView(post: post)
                    } label: {
                        VStack(alignment: .leading, spacing: 6) {
                            Text(post.title)
                                .font(.headline)
                                .lineLimit(2)
                            Text(post.body)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                                .lineLimit(2)
                        }
                        .padding(.vertical, 4)
                    }
                }
                .refreshable {
                    await viewModel.loadPosts()
                }
            }
        }
        .navigationTitle("Posts")
        .task {
            guard viewModel.posts.isEmpty else { return }
            await viewModel.loadPosts()
        }
    }
}

#Preview {
    NavigationStack {
        PostListView(viewModel: PostListViewModel())
    }
}
