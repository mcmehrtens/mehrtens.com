#!/bin/sh
# Audits .github/workflows with zizmor. Offline by default, so CI and the pre-push
# hook check the same things; --online adds the checks that need GH_TOKEN.

# renovate: datasource=pypi depName=zizmor
ZIZMOR_VERSION="1.33.1"

if [ "$1" = "--online" ]; then mode=""; else mode="--offline"; fi

if command -v uvx >/dev/null 2>&1; then
    set -- uvx --quiet "zizmor@$ZIZMOR_VERSION"
elif command -v pipx >/dev/null 2>&1; then
    set -- pipx run --spec "zizmor==$ZIZMOR_VERSION" zizmor
else
    echo "error: zizmor needs uv or pipx - https://docs.astral.sh/uv/" >&2
    exit 1
fi

exec "$@" ${mode:+"$mode"} ${GITHUB_ACTIONS:+--format=github} .github/workflows
