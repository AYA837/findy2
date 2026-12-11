# Findy

The merged Flutter app combines the normal-user experience from `findy` with
the admin and enterprise community dashboards from
`Findy-admin-community-updates`.

## Run

```shell
flutter pub get
flutter run
```

The app starts at the login screen. Demo login routes a regular account to the
normal-user home, `admin@findy.app` to the admin dashboard, and enterprise
accounts to the community dashboard.

## Test

```shell
flutter test
```
