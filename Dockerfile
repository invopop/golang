FROM golang:1.27.5-alpine

RUN apk add --update --no-cache \
  git \
  ca-certificates \
  tzdata \
  curl \
  g++ \
  protobuf \
  && update-ca-certificates

# Prepare Mage
ENV MAGE_VERSION=v1.16.0
RUN git clone -b ${MAGE_VERSION} --depth 1 https://github.com/magefile/mage /tmp/mage && \
  cd /tmp/mage && \
  go run bootstrap.go && \
  rm -fR /tmp/mage

# Install Linter, with the install script from the same release
ENV GOLANGCI_LINT_VERSION=v2.16.0
RUN wget -O- -nv https://raw.githubusercontent.com/golangci/golangci-lint/${GOLANGCI_LINT_VERSION}/install.sh | sh -s ${GOLANGCI_LINT_VERSION}

# Prepare latest for protobuf
ENV PROTOC_GEN_GO_VERSION=v1.36.11
RUN go install google.golang.org/protobuf/cmd/protoc-gen-go@${PROTOC_GEN_GO_VERSION}

# Prepare latest for grpc
ENV PROTOC_GEN_GO_GRPC_VERSION=v1.6.1
RUN go install google.golang.org/grpc/cmd/protoc-gen-go-grpc@${PROTOC_GEN_GO_GRPC_VERSION}
