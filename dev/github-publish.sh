#!/usr/bin/env bash
#
# This is how I build the official images. No CI, no build farm — I do it by
# hand on my Mac. Apple silicon builds both arches natively, it's fast, and I
# like watching it. Every ghcr.io/mutms/mdl-demo image came out of this script.
# Want your own images? Change IMAGE, run it. That's the whole trick.
#
# Set up new computer:
#
#       cd ~/Developer
#       git clone git@github.com:mutms/mdl-demo.git
#       cd ~/Developer/mdl-demo
#       container registry login ghcr.io
#
# Release steps:
#
#   1. In mpd VM update CHANGELOG.md [Unreleased] to match actual release tag!!!
#   2. Tag that commit and push the tag to github
#   3. On the Mac:
#       cd ~/Developer/mdl-demo
#       git pull
#       bash dev/macos-test-demo.sh
#       bash dev/github-publish.sh
#
#   --skodak

set -euo pipefail
# Paths are relative the mdl-demo/
cd "$(dirname "$0")/.."

IMAGE="${IMAGE:-ghcr.io/mutms/mdl-demo}"

if [ -n "$(git status --porcelain)" ]; then
    echo "error: working tree is not clean — commit or stash first" >&2
    exit 1
fi

# Offline mirrors and a custom poster are gitignored, so they slip past the check
# above — but baking either into the OFFICIAL image is exactly what I must never
# do here (gigabytes of local git repos, or someone else's branding/welcome page).
if [ -n "$(find assets/repos -mindepth 1 -not -name README.md -print -quit)" ]; then
    echo "error: assets/repos/ holds offline mirrors — this would publish an offline build" >&2
    echo "       clear them first: bash dev/prepare-offline-build.sh --clean" >&2
    exit 1
fi
if [ -n "$(find assets/poster -mindepth 1 -not -name README.md -print -quit)" ]; then
    echo "error: assets/poster/ holds a custom poster — this would publish it into the official image" >&2
    echo "       clear it first: rm -f assets/poster/title.html (or the whole poster)" >&2
    exit 1
fi

if ! TAG="$(git describe --tags --exact-match HEAD 2>/dev/null)"; then
    echo "error: HEAD is not tagged (got '$(git describe --tags --always)')" >&2
    echo "       tag the release commit first: git tag -a vX.Y.Z -m 'Release vX.Y.Z'" >&2
    exit 1
fi

if ! [[ "$TAG" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo "error: tag '$TAG' is not a release tag (expected vX.Y.Z)" >&2
    exit 1
fi

if ! remote_tag="$(git ls-remote --tags origin "refs/tags/$TAG")"; then
    echo "error: cannot query origin to check that $TAG is pushed" >&2
    exit 1
fi
if [ -z "$remote_tag" ]; then
    echo "error: tag $TAG is not on origin — push it first: git push origin $TAG" >&2
    exit 1
fi

echo "publishing $IMAGE:$TAG (and :latest)"

# --pull --no-cache: I do not trust the clever caching tricks in builder and want the latest debian
container build --pull --no-cache --arch arm64 --arch amd64 --build-arg VERSION="$TAG" -t "$IMAGE:$TAG" -f container/Containerfile .

# Pushing to ghcr.io fails now and then (400 Bad Request on a blob upload). The
# image is built by now, so never make me rebuild it: retry, and if that still
# fails, print the exact commands to finish the job by hand.
push_steps() {
    cat >&2 <<STEPS

The image is built and stays in the local store — do NOT rebuild. Finish with:

    container image push $IMAGE:$TAG
    container image tag $IMAGE:$TAG $IMAGE:latest
    container image push $IMAGE:latest

(re-run a failed push as often as needed; if it keeps failing, log in again:
 container registry login ghcr.io)
STEPS
}

push() {
    local attempt
    for attempt in 1 2 3; do
        if container image push "$1"; then
            return 0
        fi
        echo "warning: push of $1 failed (attempt $attempt/3)" >&2
        [ "$attempt" -lt 3 ] && sleep 10
    done
    return 1
}

push_steps
if ! push "$IMAGE:$TAG" \
    || ! container image tag "$IMAGE:$TAG" "$IMAGE:latest" \
    || ! push "$IMAGE:latest"; then
    echo "error: publishing $IMAGE:$TAG did not finish" >&2
    push_steps
    exit 1
fi

echo "published $IMAGE:$TAG and $IMAGE:latest"
