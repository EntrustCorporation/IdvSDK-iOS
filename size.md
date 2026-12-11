# SDK Size — iOS (arm64)

_SDK version: 100.21.1_

_App Store sizes for current iPhones (@3x assets)._

## Individual Framework Impacts

| Package                   | Base                 | Download Size Δ     | Install Size Δ      |
|---------------------------|----------------------|----------------------|----------------------|
| EntrustIdv                | Sample Native App    | 1.45 MB              | 4.03 MB              |
| BiometricToken            | EntrustIdv           | 24.7 KB              | 115.0 KB             |
| Consent                   | EntrustIdv           | 70.8 KB              | 238.7 KB             |
| Document                  | EntrustIdv           | 1017.1 KB            | 1.98 MB              |
| EntrustIdvTrial           | EntrustIdv           | 45.9 KB              | 157.0 KB             |
| FaceMotion                | EntrustIdv           | 298.0 KB             | 935.2 KB             |
| FacePhoto                 | EntrustIdv           | 153.6 KB             | 561.0 KB             |
| NFC                       | EntrustIdv           | 2.32 MB              | 5.96 MB              |
| Retry                     | EntrustIdv           | 26.5 KB              | 117.1 KB             |
| Welcome                   | EntrustIdv           | 50.3 KB              | 159.0 KB             |
| OpenSSL 3.6.2000 (SPM)    | EntrustIdv           | 1.94 MB              | 4.88 MB              |
| NFC excluding OpenSSL     | EntrustIdv + OpenSSL | 385.2 KB             | 1.08 MB              |

> **Note on OpenSSL**
>
> NFC links OpenSSL from the Swift package `https://github.com/krzyzanowskim/OpenSSL` (3.6.2000). The NFC row
> includes that package. "NFC excluding OpenSSL" applies to apps that already contain it.

> **Note on shared frameworks**
>
> Each row includes every framework its module loads. `DeviceSecurity`, for example, is in the
> row of every module that needs it, but an app ships it once. The combinations below are
> measured as whole apps, so they are **not** a plain sum of the rows above.

## Commonly Used Combinations

Totals are the **full impact on your app** (relative to a sample native app), each measured as
a whole app.

NFC links OpenSSL (1.94 MB download / 4.88 MB install). Clients who already ship OpenSSL, or who
opt out of bundling it with NFC, can use the **excl. OpenSSL** columns. Only combinations that
include NFC are affected; all other combinations are unchanged.

| Combination                                   | Download Size Δ | Install Size Δ | Download Δ, excl. OpenSSL | Install Δ, excl. OpenSSL |
|-----------------------------------------------|-----------------|-----------------|---------------------------|---------------------------|
| EntrustIdv                                    | 1.45 MB         | 4.03 MB         | 1.45 MB                   | 4.03 MB                   |
| EntrustIdv + Document                         | 2.45 MB         | 6.01 MB         | 2.45 MB                   | 6.01 MB                   |
| EntrustIdv + Document + FacePhoto             | 2.57 MB         | 6.43 MB         | 2.57 MB                   | 6.43 MB                   |
| EntrustIdv + Document + FaceMotion            | 2.71 MB         | 6.79 MB         | 2.71 MB                   | 6.79 MB                   |
| EntrustIdv + Document + NFC                   | 4.73 MB         | 11.84 MB        | 2.79 MB                   | 6.96 MB                   |
| EntrustIdv + Document + NFC + FacePhoto       | 4.85 MB         | 12.26 MB        | 2.91 MB                   | 7.38 MB                   |
| EntrustIdv + Document + NFC + FaceMotion      | 4.99 MB         | 12.63 MB        | 3.05 MB                   | 7.75 MB                   |
