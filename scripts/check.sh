#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: bash scripts/check.sh [--ci] [--png DIR] [--diff REF]

Options:
  --ci        Tolerate only Typst "unknown font family" warnings.
  --png DIR   Also render every page to DIR/<doc>-<page>.png at 150 ppi.
  --diff REF  Compare rendered pages against git REF using ImageMagick.
  -h, --help  Show this help text.
EOF
}

CI_MODE=false
PNG_DIR=""
DIFF_REF=""

while [ "$#" -gt 0 ]; do
  case "$1" in
    --ci)
      CI_MODE=true
      shift
      ;;
    --png)
      if [ "$#" -lt 2 ]; then
        echo "error: --png requires a directory argument" >&2
        usage >&2
        exit 2
      fi
      PNG_DIR="$2"
      shift 2
      ;;
    --diff)
      if [ "$#" -lt 2 ]; then
        echo "error: --diff requires a git ref argument" >&2
        usage >&2
        exit 2
      fi
      DIFF_REF="$2"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "error: unknown option: $1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

if [ ! -f "typst.toml" ] || [ ! -f "modernpro-cv.typ" ]; then
  echo "error: run scripts/check.sh from the repository root" >&2
  exit 1
fi

if ! command -v typst >/dev/null 2>&1; then
  echo "error: typst is not installed or not on PATH" >&2
  exit 1
fi

if [ -n "$DIFF_REF" ] && ! command -v magick >/dev/null 2>&1; then
  echo "error: ImageMagick (magick) is required for --diff" >&2
  exit 1
fi

REPO_ROOT="$(pwd)"
BUILD_DIR="$REPO_ROOT/.build"
PDF_DIR="$BUILD_DIR/pdf"
STDERR_LOG="$BUILD_DIR/stderr.log"

mkdir -p "$BUILD_DIR" "$PDF_DIR"
cleanup() {
  rm -f "$STDERR_LOG"
}
trap cleanup EXIT

read_toml_field() {
  local file="$1"
  local key="$2"
  awk -v key="$key" '
    /^\[package\]/ { in_pkg = 1; next }
    /^\[/ { in_pkg = 0 }
    in_pkg && $0 ~ "^" key "[[:space:]]*=" {
      sub(/^[^"]*"/, "")
      sub(/".*$/, "")
      print
      exit
    }
  ' "$file"
}

stage_local_package() {
  local tree_dir="$1"
  local pkg_root="$2"
  local pkg_name pkg_version pkg_target

  pkg_name="$(read_toml_field "$tree_dir/typst.toml" "name")"
  pkg_version="$(read_toml_field "$tree_dir/typst.toml" "version")"

  if [ -z "$pkg_name" ] || [ -z "$pkg_version" ]; then
    echo "error: could not read package name/version from $tree_dir/typst.toml" >&2
    exit 1
  fi

  pkg_target="$pkg_root/preview/$pkg_name/$pkg_version"
  rm -rf "$pkg_root"
  mkdir -p "$pkg_target"
  cp "$tree_dir/modernpro-cv.typ" "$tree_dir/typst.toml" "$pkg_target/"
  cp -R "$tree_dir/template" "$pkg_target/"
}

check_typst_warnings() {
  local label="$1"
  local log_file="$2"
  local filtered disallowed

  if [ ! -s "$log_file" ]; then
    return 0
  fi

  filtered="$(tr '\r' '\n' <"$log_file" | awk '
    NF == 0 { next }
    /^downloading @/ { next }
    /^[[:space:]]*[0-9.]+[[:space:]]+[A-Za-z]+[[:space:]]*\/[[:space:]]*[0-9.]+[[:space:]]+[A-Za-z]+[[:space:]]*\(/ { next }
    { print }
  ')"

  if [ -z "$filtered" ]; then
    return 0
  fi

  if [ "$CI_MODE" = false ]; then
    echo "[FAIL] $label (warnings are not allowed without --ci)" >&2
    printf '%s\n' "$filtered" >&2
    return 1
  fi

  disallowed="$(printf '%s\n' "$filtered" | awk '
    NF == 0 { next }
    /^(.+:[0-9]+:[0-9]+: )?warning: unknown font family:/ { next }
    { print }
  ')"

  if [ -n "$disallowed" ]; then
    echo "[FAIL] $label (disallowed warning in --ci mode)" >&2
    printf '%s\n' "$disallowed" >&2
    return 1
  fi

  return 0
}

run_typst_compile() {
  local tree_dir="$1"
  local label="$2"
  shift 2

  : >"$STDERR_LOG"
  if ! (cd "$tree_dir" && typst compile --diagnostic-format short "$@") 2>"$STDERR_LOG"; then
    echo "[FAIL] $label" >&2
    cat "$STDERR_LOG" >&2
    return 1
  fi

  check_typst_warnings "$label" "$STDERR_LOG"
}

PASS_COUNT=0
FAIL_COUNT=0

compile_doc() {
  local tree_dir="$1"
  local allow_missing="$2"
  local pdf_out_dir="$3"
  local png_out_dir="$4"
  local doc_name="$5"
  local src_rel="$6"
  shift 6

  if [ ! -f "$tree_dir/$src_rel" ]; then
    if [ "$allow_missing" = true ]; then
      return 0
    fi
    echo "[FAIL] $doc_name (missing source: $src_rel)" >&2
    FAIL_COUNT=$((FAIL_COUNT + 1))
    return 1
  fi

  if [ -n "$pdf_out_dir" ]; then
    if ! run_typst_compile "$tree_dir" "$doc_name" "$@" "$src_rel" "$pdf_out_dir/${doc_name}.pdf"; then
      FAIL_COUNT=$((FAIL_COUNT + 1))
      return 1
    fi
  fi

  if [ -n "$png_out_dir" ]; then
    rm -f "$png_out_dir/${doc_name}"-[0-9]*.png
    if ! run_typst_compile "$tree_dir" "${doc_name} (png)" --ppi 150 "$@" "$src_rel" "$png_out_dir/${doc_name}-{p}.png"; then
      FAIL_COUNT=$((FAIL_COUNT + 1))
      return 1
    fi
  fi

  PASS_COUNT=$((PASS_COUNT + 1))
  return 0
}

compile_tree() {
  local tree_dir="$1"
  local allow_missing="$2"
  local pkg_root="$3"
  local pdf_out_dir="$4"
  local png_out_dir="$5"
  local style scenario

  stage_local_package "$tree_dir" "$pkg_root"

  compile_doc "$tree_dir" "$allow_missing" "$pdf_out_dir" "$png_out_dir" \
    "example_single" "example_single.typ" || true
  compile_doc "$tree_dir" "$allow_missing" "$pdf_out_dir" "$png_out_dir" \
    "example_double" "example_double.typ" || true

  for style in flat material glass harmonious classic; do
    compile_doc "$tree_dir" "$allow_missing" "$pdf_out_dir" "$png_out_dir" \
      "example_photo_styles-${style}" "example_photo_styles.typ" \
      --input "photo-style=${style}" || true
  done

  compile_doc "$tree_dir" "$allow_missing" "$pdf_out_dir" "$png_out_dir" \
    "header-overflow" "tests/header-overflow.typ" \
    --root . || true
  compile_doc "$tree_dir" "$allow_missing" "$pdf_out_dir" "$png_out_dir" \
    "header-overflow-inline" "tests/header-overflow.typ" \
    --root . --input mode=inline --input long=true --input icons=true --input count=3 || true
  compile_doc "$tree_dir" "$allow_missing" "$pdf_out_dir" "$png_out_dir" \
    "header-overflow-rail" "tests/header-overflow.typ" \
    --root . --input mode=rail --input long=true --input icons=true --input count=3 || true

  compile_doc "$tree_dir" "$allow_missing" "$pdf_out_dir" "$png_out_dir" \
    "legacy-example-single" "legacy/example-single-legacy.typ" \
    --root . || true
  compile_doc "$tree_dir" "$allow_missing" "$pdf_out_dir" "$png_out_dir" \
    "legacy-example-double" "legacy/example-double-legacy.typ" \
    --root . || true
  compile_doc "$tree_dir" "$allow_missing" "$pdf_out_dir" "$png_out_dir" \
    "legacy-coverletter" "legacy/coverletter-legacy.typ" \
    --root . || true

  compile_doc "$tree_dir" "$allow_missing" "$pdf_out_dir" "$png_out_dir" \
    "template-cv-single" "template/cv-single.typ" \
    --package-path "$pkg_root" || true
  compile_doc "$tree_dir" "$allow_missing" "$pdf_out_dir" "$png_out_dir" \
    "template-cv-double" "template/cv-double.typ" \
    --package-path "$pkg_root" || true

  compile_doc "$tree_dir" "$allow_missing" "$pdf_out_dir" "$png_out_dir" \
    "stress-cv" "tests/stress-cv.typ" \
    --root . || true
  compile_doc "$tree_dir" "$allow_missing" "$pdf_out_dir" "$png_out_dir" \
    "stress-cv-us-letter" "tests/stress-cv.typ" \
    --root . --input paper=us-letter || true
  compile_doc "$tree_dir" "$allow_missing" "$pdf_out_dir" "$png_out_dir" \
    "two-column" "tests/two-column.typ" \
    --root . || true
  compile_doc "$tree_dir" "$allow_missing" "$pdf_out_dir" "$png_out_dir" \
    "single-page" "tests/single-page.typ" \
    --root . || true
  compile_doc "$tree_dir" "$allow_missing" "$pdf_out_dir" "$png_out_dir" \
    "single-page-no-continue" "tests/single-page.typ" \
    --root . --input continue-header=false || true
  compile_doc "$tree_dir" "$allow_missing" "$pdf_out_dir" "$png_out_dir" \
    "publication-helper" "tests/publication-helper.typ" \
    --root . || true
  for scenario in enum paper metadata paragraph dates; do
    compile_doc "$tree_dir" "$allow_missing" "$pdf_out_dir" "$png_out_dir" \
      "entry-regression-${scenario}" "tests/entry-regressions.typ" \
      --root . --input "case=${scenario}" || true
  done
}

WORK_PNG_DIR=""
if [ -n "$PNG_DIR" ]; then
  mkdir -p "$PNG_DIR"
  WORK_PNG_DIR="$(cd "$PNG_DIR" && pwd)"
elif [ -n "$DIFF_REF" ]; then
  WORK_PNG_DIR="$BUILD_DIR/diff-work-png"
  rm -rf "$WORK_PNG_DIR"
  mkdir -p "$WORK_PNG_DIR"
fi

compile_tree "$REPO_ROOT" false "$BUILD_DIR/pkg" "$PDF_DIR" "$WORK_PNG_DIR"

if [ "$FAIL_COUNT" -gt 0 ]; then
  echo "Compile summary: $PASS_COUNT passed, $FAIL_COUNT failed" >&2
  exit 1
fi

echo "Compile summary: $PASS_COUNT passed, $FAIL_COUNT failed"

if [ -n "$DIFF_REF" ]; then
  if ! git rev-parse --verify "${DIFF_REF}^{commit}" >/dev/null 2>&1; then
    echo "error: unknown git ref: $DIFF_REF" >&2
    exit 1
  fi

  REF_DIR="$BUILD_DIR/ref"
  REF_PKG_DIR="$BUILD_DIR/ref-pkg"
  REF_PNG_DIR="$BUILD_DIR/diff-ref-png"
  DIFF_OUT_DIR="$BUILD_DIR/diff"

  rm -rf "$REF_DIR" "$REF_PKG_DIR" "$REF_PNG_DIR" "$DIFF_OUT_DIR"
  mkdir -p "$REF_DIR" "$REF_PNG_DIR" "$DIFF_OUT_DIR"

  git archive "$DIFF_REF" | tar -x -C "$REF_DIR"

  REF_PASS_BEFORE="$PASS_COUNT"
  compile_tree "$REF_DIR" true "$REF_PKG_DIR" "" "$REF_PNG_DIR"

  if [ "$FAIL_COUNT" -gt 0 ]; then
    echo "error: failed to render reference $DIFF_REF ($FAIL_COUNT failed)" >&2
    exit 1
  fi

  REF_RENDERED=$((PASS_COUNT - REF_PASS_BEFORE))
  echo "Rendered $REF_RENDERED reference document(s) from $DIFF_REF"

  PAGE_LIST="$BUILD_DIR/diff-pages.txt"
  {
    (cd "$REF_PNG_DIR" && for f in *.png; do [ -e "$f" ] && printf '%s\n' "$f"; done)
    (cd "$WORK_PNG_DIR" && for f in *.png; do [ -e "$f" ] && printf '%s\n' "$f"; done)
  } | sort -u >"$PAGE_LIST"

  CHANGED=0
  ADDED=0
  REMOVED=0
  UNCHANGED=0

  while IFS= read -r page_file; do
    [ -z "$page_file" ] && continue
    ref_png="$REF_PNG_DIR/$page_file"
    work_png="$WORK_PNG_DIR/$page_file"
    diff_png="$DIFF_OUT_DIR/$page_file"

    if [ ! -f "$ref_png" ]; then
      echo "added: $page_file"
      ADDED=$((ADDED + 1))
    elif [ ! -f "$work_png" ]; then
      echo "removed: $page_file"
      REMOVED=$((REMOVED + 1))
    else
      ref_dim="$(magick identify -format '%wx%h' "$ref_png")"
      work_dim="$(magick identify -format '%wx%h' "$work_png")"

      set +e
      metric="$(magick compare -metric AE "$ref_png" "$work_png" "$diff_png" 2>&1)"
      cmp_rc=$?
      set -e

      if [ "$ref_dim" != "$work_dim" ]; then
        if [ ! -f "$diff_png" ]; then
          magick "$ref_png" "$work_png" +append "$diff_png"
        fi
        echo "changed: $page_file (size ${ref_dim} -> ${work_dim}, AE=${metric})"
        CHANGED=$((CHANGED + 1))
      elif [ "$cmp_rc" -eq 0 ]; then
        rm -f "$diff_png"
        UNCHANGED=$((UNCHANGED + 1))
      elif [ "$cmp_rc" -eq 1 ]; then
        echo "changed: $page_file (AE=${metric})"
        CHANGED=$((CHANGED + 1))
      else
        echo "error: magick compare failed for $page_file: $metric" >&2
        exit 1
      fi
    fi
  done <"$PAGE_LIST"

  rm -f "$PAGE_LIST"
  echo "Diff summary (vs $DIFF_REF): $CHANGED changed, $ADDED added, $REMOVED removed, $UNCHANGED unchanged"
fi
