
# PHP Docker Images

This repository provides Docker images for multiple PHP versions, configured for development and testing environments. Each image includes support for various PHP extensions and tools.

---

## Available Tags

| Tag | PHP status | Rebuilt | Platforms |
|-----|------------|---------|-----------|
| `7.1` – `7.4` | EOL, frozen | no (upstream base no longer updated) | amd64 |
| `8.0`, `8.1` | EOL, frozen | no (upstream base no longer updated) | amd64 |
| `8.2` | Security fixes until 2026-12-31 | yes | amd64, arm64 |
| `8.3` | Security fixes only | yes | amd64, arm64 |
| `8.4` | Active | yes | amd64, arm64 |
| `8.5`, `latest` | Active | yes | amd64, arm64 |

> EOL tags get no PHP or OS security fixes. Use them only for local development and testing of legacy code.

### Tag scheme and history

- `X.Y` is a floating tag that always points to the newest build.
- `X.Y-YYYYMMDD` is an immutable tag for one specific build. It is never overwritten.

Pin a dated tag when you need a reproducible image:

```bash
docker pull vadymsemeniuk/docker-php:8.4            # newest build
docker pull vadymsemeniuk/docker-php:8.4-20260515   # exact build from 2026-05-15
```

Every build and its digest is listed in [CHANGELOG.md](CHANGELOG.md).

---

## Features

- **Multiple PHP versions**: 7.1 through 8.5, each as a separate image tag.
- **FPM-based**: All images use `php-fpm` as the process manager.
- **Multi-arch**: PHP 8.2+ images are built for `linux/amd64` and `linux/arm64`. PHP 7.x–8.1 is `linux/amd64` only (QEMU arm64 emulation crashes on Buster/Bullseye-based images).
- **Configurable build**: Optional extensions enabled via build arguments.
- **Included by default**: PDO (MySQL, PostgreSQL), GD.

---

## Getting Started

### Pull an Image

```bash
docker pull vadymsemeniuk/docker-php:8.4
docker pull vadymsemeniuk/docker-php:7.4
```

### Build Locally

```bash
docker build -f DockerFile-84 -t vadymsemeniuk/docker-php:8.4 .
```

#### Build Arguments

Customize the image using the following optional build arguments:

| Argument            | Description                      | Default |
|---------------------|----------------------------------|---------|
| `INSTALL_SOAP`      | Enable SOAP extension            | `false` |
| `INSTALL_XDEBUG`    | Enable xDebug extension          | `false` |
| `INSTALL_PHPREDIS`  | Enable Redis extension           | `false` |
| `INSTALL_BCMATH`    | Enable BCMath extension          | `false` |
| `INSTALL_MEMCACHED` | Enable Memcached extension       | `false` |
| `INSTALL_OPCACHE`   | Enable Opcache extension         | `false` |
| `INSTALL_MYSQLI`    | Enable MySQLi extension          | `false` |
| `INSTALL_INTL`      | Enable Intl extension            | `false` |

> **Note:** `INSTALL_AEROSPIKE` is only available in the `7.1` image. The Aerospike PHP client does not support PHP 7.2+.

Example:

```bash
docker build -f DockerFile-84 \
  --build-arg INSTALL_XDEBUG=true \
  --build-arg INSTALL_OPCACHE=true \
  -t vadymsemeniuk/docker-php:8.4 .
```

---

### Run the Container

```bash
docker run -d -p 9000:9000 -v $(pwd):/var/www vadymsemeniuk/docker-php:8.4
```

---

## Build & Push

```bash
./build-and-push.sh            # rebuild supported versions (8.2–8.5)
./build-and-push.sh 8.4        # rebuild specific versions
./build-and-push.sh --snapshot # only preserve current tags, build nothing
```

The script:

1. Copies every currently published `X.Y` image to `X.Y-<date it was pushed>` if that tag doesn't exist yet. This happens in the registry and takes no rebuild.
2. Rebuilds with `--pull --no-cache` so the latest base image and apt packages are used.
3. Pushes the result as `X.Y` and `X.Y-<today>` (and `latest` for 8.5).
4. Appends a row to [CHANGELOG.md](CHANGELOG.md).

Rebuild supported versions monthly or after a notable CVE. Check an image with `docker scout cves vadymsemeniuk/docker-php:8.4`.

---

## Configuration Files

The following configuration files are included and mounted into the container:

- **PHP Configuration**: `configs/php.ini`
- **PHP-FPM Pool Configuration**: `configs/php-fpm.pool.conf`
- **xDebug Configuration**: `configs/xdebug.ini`
- **Opcache Configuration**: `configs/opcache.ini`

---

## Extensions

### Included by Default

- **GD**: Image manipulation (JPEG, FreeType).
- **PDO**: Database support for MySQL and PostgreSQL.

### Optional (via Build Arguments)

- **SOAP**: SOAP-based web services.
- **xDebug**: Debugging and profiling.
- **Redis**: Redis integration.
- **BCMath**: Arbitrary precision mathematics.
- **Memcached**: Caching layer.
- **Opcache**: PHP opcode caching.
- **MySQLi**: Extended MySQL support.
- **Intl**: Internationalization support.

---

## Exposed Ports

- **9000**: Default PHP-FPM port.

---

## License

This Docker image is licensed under the [MIT License](LICENSE).

---

For issues or contributions, feel free to open an issue or submit a pull request.
