# golang

The Go image Invopop's services are built and developed with: the official Alpine image plus git, g++, protobuf, the Go protobuf and gRPC plugins, [Mage](https://magefile.org) and [golangci-lint](https://golangci-lint.run).

It's public, for `linux/amd64` and `linux/arm64`, and needs no login:

```
docker pull ghcr.io/invopop/golang:1.27.5-alpine
```

Use a versioned tag rather than `latest`, which follows the newest release.

## Releasing a new version

Change the Go version in the `FROM` line of the [Dockerfile](./Dockerfile) and open a pull request, or use the one Dependabot opens when a new Go release is out. The image is built on the pull request, and published when it's merged into `main`, tagged with that Go version.

For a new minor version of Go, check that golangci-lint was built with it too: it refuses projects that target a newer Go than its own.

Changing anything else, such as a tool version, publishes the image again under the same tag. To use an image that never changes, pin it by digest.

## Building locally

```
docker build -t golang:dev .
```
