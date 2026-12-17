#!/bin/sh
#
# src/emit-yamllint-yml.sh
#
# Choose the `yamllint` configuration for the lint step. A repository with its
# own configuration keeps it. Any other repository gets the default below,
# written outside the workspace so the checkout stays clean.

set -euf

: "${RUNNER_TEMP:?RUNNER_TEMP is required}"
: "${GITHUB_OUTPUT:?GITHUB_OUTPUT is required}"

for file in .yamllint .yamllint.yaml .yamllint.yml; do
  if [ -f "${file}" ]; then
    printf '%s\n' "Found an existing yamllint configuration: ${file}"
    printf '%s\n' "config=${file}" >>"${GITHUB_OUTPUT}"
    exit 0
  fi
done

config_dir="${RUNNER_TEMP}/lint-yaml"
config="${config_dir}/.yamllint.yml"

printf '%s\n' "No yamllint configuration found, writing the default to ${config}"
mkdir -p "${config_dir}"

cat >"${config}" <<'EOF'
extends: relaxed

rules:
  comments:
    level: error
    require-starting-space: true
    ignore-shebangs: true
    min-spaces-from-content: 1

  comments-indentation:
    level: error

  document-start:
    level: error
    present: false

  document-end:
    level: error
    present: false

  empty-lines:
    level: error
    max: 1

  indentation:
    level: error
    spaces: 2
    indent-sequences: true

  quoted-strings:
    quote-type: single
    required: only-when-needed

  line-length:
    max: 120
EOF

# `yamllint` fails when the file named by `ignore-from-file` is missing.
if [ -f .gitignore ]; then
  printf '\n%s\n' "ignore-from-file: .gitignore" >>"${config}"
fi

printf '%s\n' "config=${config}" >>"${GITHUB_OUTPUT}"
