# The image holds the released binary and nothing else to run: the workflow
# builds dist/shackle-linux-<arch> once (scripts/build.sh) and this file copies
# it in, so the binary in the image is byte for byte the one on the release
# page. To build the image by hand, run scripts/build.sh first.
#
# distroless/static brings the CA certificates the cloud APIs need and a
# non-root user; there is no shell and no package manager.
FROM gcr.io/distroless/static-debian13:nonroot@sha256:8ce6dd87e9823c5b48dcfb2c8604714ccb351ce59607327bcc4957448da279b5
ARG TARGETARCH
COPY dist/shackle-linux-${TARGETARCH} /usr/local/bin/shackle
ENTRYPOINT ["/usr/local/bin/shackle"]
