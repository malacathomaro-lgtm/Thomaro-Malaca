# Malaca Connect

Laboratory Activity 3

## Lab Activity 3: Discussion

The Profile tab presents the user's cover and profile photos, name, follower
counts, and Follow and Message actions. Its Posts, About, and Photos tabs use a
`TabBar` and `TabBarView`; the Photos tab displays the gallery with
`GridView.builder`. The reusable `PostCard`, `CustomInfo`, and `CustomButton`
widgets keep the feed, profile, and notifications consistent.

Feed and notification images can be loaded from bundled assets or HTTP(S)
sources, with fallbacks for empty or unavailable images. The app uses a shared
dark theme and centralized colors so screens have consistent backgrounds,
surfaces, and text contrast.

## Implemented features

- Ten newsfeed posts with individual authors, dates, text, likes, and optional
  images.
- Twenty scrollable notifications using current newsfeed names and posts.
- A Profile screen with Posts, About, and Photos tabs.
- Home, Notifications, Friends, and Profile bottom navigation.
- Dark theme, reusable widgets, and image fallbacks.

## Run the app

From the project root:

```sh
flutter pub get
flutter run
```

Run the widget tests with:

```sh
flutter test
```
