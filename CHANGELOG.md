# Image history

Every build is published under an immutable dated tag (`X.Y-YYYYMMDD`) and the
floating tag (`X.Y`) is moved to it. Old dated tags are never overwritten, so any
previous build can still be pulled, e.g. `docker pull vadymsemeniuk/docker-php:8.4-20260515`.

New rows are appended by `build-and-push.sh`.

| Date | Tag | Immutable tag | Change | Platforms | Digest |
|------|-----|---------------|--------|-----------|--------|
| 2017-08-31 | `php-fpm7.1` | `php-fpm7.1` | Original PHP 7.1 image | amd64 | |
| 2024-11-19 | `php-fpm7.1` | `php-fpm7.1-111924.001` | PHP 7.1 update | amd64 | `sha256:d083a16db746` |
| 2026-05-15 | `7.1` | `7.1-20260515` | Initial multi-version release | amd64 | `sha256:7ce66c6ba4a3` |
| 2026-05-15 | `7.2` | `7.2-20260515` | Initial multi-version release | amd64 | `sha256:326f3c826bd8` |
| 2026-05-15 | `7.3` | `7.3-20260515` | Initial multi-version release | amd64 | `sha256:b8ede61b09c4` |
| 2026-05-15 | `7.4` | `7.4-20260515` | Initial multi-version release | amd64 | `sha256:e1c2815ac2c5` |
| 2026-05-15 | `8.0` | `8.0-20260515` | Initial multi-version release | amd64 | `sha256:e842107ce0dd` |
| 2026-05-15 | `8.1` | `8.1-20260515` | Initial multi-version release | amd64 | `sha256:ba63318fe271` |
| 2026-05-15 | `8.2` | `8.2-20260515` | Initial multi-version release | amd64,arm64 | `sha256:2c65fb2bc69a` |
| 2026-05-15 | `8.3` | `8.3-20260515` | Initial multi-version release | amd64,arm64 | `sha256:175400fae035` |
| 2026-05-15 | `8.4` | `8.4-20260515` | Initial multi-version release | amd64,arm64 | `sha256:63d2f164c02e` |
| 2026-05-15 | `8.5` | `8.5-20260515` | Initial multi-version release (`latest`) | amd64,arm64 | `sha256:db4b65d70e53` |
| 2026-12-07 | `8.2` | `8.2-20261207` | rebuild (fresh base image + apt packages) | amd64,arm64 | `sha256:6660e238dab7` |
| 2026-12-07 | `8.3` | `8.3-20261207` | rebuild (fresh base image + apt packages) | amd64,arm64 | `sha256:bfb7148d2e13` |
| 2026-12-07 | `8.4` | `8.4-20261207` | rebuild (fresh base image + apt packages) | amd64,arm64 | `sha256:74d3d82ccbe8` |
| 2026-12-07 | `8.5` | `8.5-20261207` | rebuild (fresh base image + apt packages) | amd64,arm64 | `sha256:f6cac2a29bbb` |
| 2026-12-07 | `8.2` | `8.2-20261207.2` | rebuild: OCI authors label instead of MAINTAINER | amd64,arm64 | `sha256:a1460c14cecc` |
| 2026-12-07 | `8.3` | `8.3-20261207.2` | rebuild: OCI authors label instead of MAINTAINER | amd64,arm64 | `sha256:fcddf0571866` |
| 2026-12-07 | `8.4` | `8.4-20261207.2` | rebuild: OCI authors label instead of MAINTAINER | amd64,arm64 | `sha256:f042b574a942` |
| 2026-12-07 | `8.5` | `8.5-20261207.2` | rebuild: OCI authors label instead of MAINTAINER | amd64,arm64 | `sha256:b45d1072f5f4` |
