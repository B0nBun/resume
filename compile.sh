#!/usr/bin/bash

set -euo pipefail

ROOT_DIR=$(dirname "$(realpath "$0")")
cd $ROOT_DIR

for translation_file in $(find ./translations -type f); do
    # Extracting the basename without an extension
    translation_file_base="$(basename "${translation_file}")"
    lang="${translation_file_base%.yaml}"
    # Removing a dot from start of a path, so typst resolves it as an "absolute" path (i.e. path relative to project-root directory)
    translation_file="${translation_file#.}"
    # Compiling
    typst compile --root ${ROOT_DIR} \
        --input translation-file=${translation_file} \
        --input lang=${lang} \
        src/main.typ resume-${lang}.pdf
done