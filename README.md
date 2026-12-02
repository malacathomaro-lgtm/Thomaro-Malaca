# Malaca Connect

Laboratory Activity 2A - List Widgets

## Discussion

`ListView.builder` displays the newsfeed efficiently by creating post cards as
they are needed while scrolling. The Notifications screen uses
`ListView.separated` to show a scrollable list with dividers between rows.
Keeping each post and notification's data separate from its reusable widget
makes the screens easier to update. The Like button updates its post using
`setState`.

## Implemented features

- Ten newsfeed posts with individual authors, dates, text, likes, and optional
  images.
- Twenty scrollable notifications using the current newsfeed names and posts.
- A dynamic app-bar title and Home, Notifications, Friends, and Profile tabs.
- Malaca Connect branding and a custom teal color palette.

Friends and Profile currently display placeholder content.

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
