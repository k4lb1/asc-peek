<img src="docs/asc-peek.svg" alt="asc-peek logo: data suspended in aspic" width="96" align="right">

# asc-peek

A small command-line tool for the App Store Connect API: app and version states, the newest reviews, daily sales,
analytics reports, and raw requests for anything else, including changes to store texts.

The API client is [ASCKit](https://github.com/k4lb1/app-sales-overview/tree/main/Sources/ASCKit) from App Sales
Overview; Swift Package Manager fetches it on the first build.

## Setup

Create an API key in App Store Connect (Users and Access → Integrations) and put it next to a config file:

```sh
mkdir -p ~/.appstoreconnect
# ~/.appstoreconnect/config.json: {"issuer": "…", "keyID": "…", "vendorNumber": "…"}
# ~/.appstoreconnect/AuthKey_<keyID>.p8
```

`vendorNumber` is only needed for `sales` and `report`.

## Usage

```sh
swift run asc-peek                       # apps, version states, newest reviews
swift run asc-peek sales [yyyy-MM-dd]    # daily sales summary (default: yesterday)
swift run asc-peek discovery [days]      # impressions, page views, gets per app and day
swift run asc-peek request-analytics     # ask Apple to produce ongoing analytics reports
swift run asc-peek raw /v1/apps limit=5  # any GET request, pretty-printed
swift run asc-peek patch <path> <file>   # send the JSON in <file> as a change
swift run asc-peek post <path> <file>    # create a resource from the JSON in <file>
swift run asc-peek delete <path>         # remove a resource
swift run asc-peek report <path> k=v …   # any gzipped report, e.g. /v1/financeReports
```

To call it from anywhere, build once with `swift build -c release` and link `.build/release/asc-peek` into your `PATH`.

## License

[PolyForm Noncommercial License 1.0.0](LICENSE): free to read, use and change for any noncommercial purpose.
