#!/usr/bin/env bash
set -euo pipefail
EDITION_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$EDITION_DIR/../../../.." && pwd)"
for tool in pdflatex pdfinfo pdffonts pdftotext pdftoppm sha256sum python3; do
  command -v "$tool" >/dev/null 2>&1 || { echo "required build tool missing: $tool" >&2; exit 69; }
done
cd "$EDITION_DIR"
REL_TEX="papers/reverse_hierarchical_entropy/editions/20261209_g4_c1/main.tex"
COMMIT="$(git -C "$REPO_ROOT" rev-parse HEAD)"
BRANCH="$(git -C "$REPO_ROOT" branch --show-current)"
SOURCE_SHA="$(sha256sum main.tex | awk '{print $1}')"
SOURCE_BLOB="$(git -C "$REPO_ROOT" hash-object "$EDITION_DIR/main.tex")"
SOURCE_DATE_EPOCH="$(git -C "$REPO_ROOT" log -1 --format=%ct "$COMMIT" -- "$REL_TEX")"
if [[ -z "$SOURCE_DATE_EPOCH" ]]; then echo 'source file is not committed; refusing non-reproducible build' >&2; exit 65; fi
export SOURCE_DATE_EPOCH
export TZ=UTC
export LC_ALL=C
rm -rf "$EDITION_DIR/build"+rm -f "$EDITION_DIR/main.pdf" "$EDITION_DIR/build_receipt.json"
mkdir -p build
pdflatex -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=build main.tex
pdflatex -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=build main.tex
if grep -E 'Reference .*undefined|Citation .*undefined|There were undefined references|There were undefined citations' build/main.log; then
  echo 'unresolved LaTeX references/citations' >&2; exit 66
fi
pdfinfo build/main.pdf > build/pdfinfo.txt
pdffonts build/main.pdf > build/pdffonts.txt
pdftotext -layout build/main.pdf build/main.txt
grep -q 'A4' build/pdfinfo.txt || { echo 'PDF page size is not A4' >&2; exit 67; }
awk 'NR > 2 { count++; if ($4 != "yes") { print "font is not embedded: " $1 > "/dev/stderr"; bad=1 } } END { if (count == 0) { print "no fonts found in PDF" > "/dev/stderr"; bad=1 } exit bad }' build/pdffonts.txt
test -s build/main.txt || { echo 'PDF text extraction is empty' >&2; exit 68; }
mkdir -p build/page_images
pdftoppm -png -r 120 build/main.pdf build/page_images/page >/dev/null 2>&1
sha256sum build/page_images/*.png > build/page_images.sha256
PDF_SHA="$(sha256sum build/main.pdf | awk '{print $1}')"
cp build/main.pdf main.pdf
PAGE_COUNT="$(awk -F: '/^Pages:/ { gsub(/[[:space:]]/, "", $2); print $2 }' build/pdfinfo.txt)"
python3 - "$SOURCE_SHA" "$SOURCE_BLOB" "$PDF_SHA" "$COMMIT" "$BRANCH" "$SOURCE_DATE_EPOCH" "$PAGE_COUNT" <<'PY'
import hashlib, json, pathlib, subprocess, sys, datetime
src_sha, src_blob, pdf_sha, commit, branch, epoch, page_count = sys.argv[1:]
root = pathlib.Path('.')
def sha(path): return hashlib.sha256(path.read_bytes()).hexdigest()
receipt = {
  'paper_id': 'PAP-0030', 'version': 'G4-C1',
  'built_utc': datetime.datetime.now(datetime.timezone.utc).isoformat(),
  'source': {'path': 'main.tex', 'sha256': src_sha, 'git_blob': src_blob, 'git_commit': commit, 'git_branch': branch, 'source_date_epoch': int(epoch)},
  'pdf': {'path': 'main.pdf', 'sha256': pdf_sha, 'bytes': (root/'main.pdf').stat().st_size, 'page_count': int(page_count)},
  'toolchain': {'pdflatex': subprocess.check_output(['pdflatex','--version'],text=True).splitlines()[0], 'pdfinfo': subprocess.check_output(['pdfinfo','-v'],stderr=subprocess.STDOUT,text=True).splitlines()[0]},
  'checks': {'two_pdflatex_passes': True, 'undefined_references_or_citations': False, 'a4_page_size': 'A4' in (root/'build/pdfinfo.txt').read_text(errors='replace'), 'all_fonts_embedded': all(line.split()[3] == 'yes' for line in (root/'build/pdffonts.txt').read_text(errors='replace').splitlines()[2:] if line.strip()), 'nonempty_text_extraction': (root/'build/main.txt').stat().st_size > 0, 'pdfinfo': (root/'build/pdfinfo.txt').read_text(errors='replace'), 'pdffonts': (root/'build/pdffonts.txt').read_text(errors='replace'), 'rendered_page_sha256_file': 'build/page_images.sha256'},
  'build_commands': ['pdflatex -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=build main.tex', 'pdflatex -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=build main.tex']
}
(root/'build_receipt.json').write_text(json.dumps(receipt,indent=2)+'\n',encoding='utf-8')
PY
printf 'source_sha256=%s\nsource_git_blob=%s\npdf_sha256=%s\npage_count=%s\n' "$SOURCE_SHA" "$SOURCE_BLOB" "$PDF_SHA" "$PAGE_COUNT"
