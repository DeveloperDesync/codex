# iPhone Starter App (SwiftUI)

This repo now contains a small iPhone app starter in `IPhoneStarterApp/`.

## What it includes

- SwiftUI entry app (`IPhoneStarterApp.swift`)
- Basic model (`Post`)
- Async API service (`APIService`) fetching sample posts
- View model (`PostListViewModel`) with loading and error state
- Main list screen + detail screen (`PostListView`, `PostDetailView`)

## Run in Xcode

1. Open Xcode and create a new **iOS App** project.
2. Set interface to **SwiftUI** and language to **Swift**.
3. Replace the generated Swift files with the files in `IPhoneStarterApp/`.
4. Build and run on an iPhone simulator.

## Next build steps

- Add login/authentication flow
- Add persistent storage (SwiftData or Core Data)
- Add unit tests for `PostListViewModel`
- Add feature folders and environment-based API config
