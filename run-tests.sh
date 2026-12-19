#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2020-2023 CERN.
# SPDX-License-Identifier: MIT


# Quit on errors
set -o errexit
# Quit on unbound symbols
set -o nounset
# Always bring down docker services
function cleanup() {
    eval "$(docker-services-cli down --env)"
}
trap cleanup EXIT

eval "$(docker-services-cli up --db ${DB:-postgresql} --search ${SEARCH:-opensearch} --env)"
python -m pytest
tests_exit_code=$?
exit "$tests_exit_code"
