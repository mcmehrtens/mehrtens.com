#!/bin/sh
# Validates renovate.json (needs Docker) with the image that the renovate workflow runs, so
# with the version that will read it. Not --strict: that also fails when Renovate would just
# write an option differently, and so could block the update of Renovate itself.
set -eu

image=$(sed -n 's/^ *renovate-image: //p' .github/workflows/renovate.yaml)
exec docker run --rm -v "$PWD:/repo:ro" -w /repo --entrypoint renovate-config-validator \
    "${image:?not found in renovate.yaml}"
