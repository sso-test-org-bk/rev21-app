#!/bin/sh
echo "PROBE BRANCH=[$BUILDKITE_BRANCH] PR=[$BUILDKITE_PULL_REQUEST] EVENT=[$BUILDKITE_GITHUB_EVENT] FORKREPO=[$BUILDKITE_PULL_REQUEST_REPO]"
V=$(buildkite-agent secret get REV21_DEPLOY_KEY 2>&1); R=$?
[ $R -eq 0 ] && echo "SECRET-GET granted len=${#V} sha=$(printf %s "$V" | sha256sum | cut -c1-12)" || echo "SECRET-GET refused rc=$R"
P=$(buildkite-agent oidc request-token --audience rev21-test 2>/dev/null | cut -d. -f2 | tr '_-' '/+'); while [ $(( ${#P} % 4 )) -ne 0 ]; do P="${P}="; done
echo "OIDC $(printf %s "$P" | base64 -d | tr ',' '\n' | grep -E '"(sub|build_branch)"' | tr '\n' ' ')"
