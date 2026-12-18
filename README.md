# CloudX InMobi adapter Swift package

This repository distributes the InMobi adapter for the CloudX iOS SDK.

## Requirements

- iOS 13 or later
- Xcode 15 or later
- CloudX Core 3.9.1 or later

## Installation

Add this package in Xcode:

```text
https://github.com/cloudx-io/cloudx-ios-swift-package-adapter-inmobi.git
```

Select an exact package version from the compatibility table. Add the
`CloudXInMobiAdapter` product to the app target.

Add `-ObjC` to the app target's **Other Linker Flags**. The package uses this
flag to retain the adapter registration code.

| Package version | CloudX adapter | InMobi SDK |
| --- | --- | --- |
| `11060000.0.0` | `11.6.0.0` | `11.6.0` |
| `11050000.0.0` | `11.5.0.0` | `11.5.0` |

The package installs CloudX Core and InMobi SDK as dependencies. Import
`CloudXCore` in the application. The adapter registers when the application
loads.

## Versioning

CloudX adapter versions have four components. Swift package versions use three.
The package tag joins the adapter components into the major number. For example,
adapter `11.5.0.0` uses package version `11050000.0.0`.

## License

The CloudX adapter uses the Business Source License 1.1. See [LICENSE](LICENSE).
