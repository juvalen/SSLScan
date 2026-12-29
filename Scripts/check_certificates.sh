#!/bin/bash
# Scan TLS endpoints with sslscan and build certificate reports.
set -euo pipefail

PROG=${0##*/}
XSL_DIR=/usr/local/share/check_certificates
DEFAULT_INPUT=input.list
DEFAULT_OUTDIR=Salida
input=
outdir=
mode=normal    # normal | quiet (-Q) | subject (-q)

usage() {
    cat <<USAGE
Usage: $PROG [-i FILE] [-o DIR] [-q | -Q] [-h]

Options:
  -i, --input FILE   Target list, one host[:port] per line, # comments (asked if omitted; default: $DEFAULT_INPUT)
  -o, --output DIR   Output directory, created if missing (asked if omitted; default: $DEFAULT_OUTDIR)
  -q, --subject      Print only the certificate subjects
  -Q, --quiet        Suppress screen output (errors are still shown)
  -h, --help         Show this help and exit

Generated files in DIR:
  output.xml         Raw sslscan results in XML
  certificates.xml   Produces certificate details (by certificates.xsl)
  certificates.csv   Produces CSV listing (by csv.xsl)

The .xsl files are installed in /usr/local/share/check_certificates/ (certificates.xsl & csv.xsl).

Example:
  $PROG -i servers.list -o Salida/
USAGE
}

die() { echo "$PROG: $*" >&2; exit 1; }

# ask VAR PROMPT DEFAULT: prompt only when VAR is empty.
# Without a terminal (cron, pipes) the default is used silently.
ask() {
    local -n var=$1
    [[ -z $var ]] || return 0
    if [[ -t 0 ]]; then
        read -e -r -p "$2 [$3]: " var || die "aborted"
        var=${var/#\~/$HOME}
    fi
    var=${var:-$3}
}

while (( $# )); do
    case $1 in
        -i|--input)  [[ -n ${2:-} ]] || die "$1 requires an argument"; input=$2; shift 2 ;;
        --input=*)   input=${1#*=}; shift ;;
        -o|--output) [[ -n ${2:-} ]] || die "$1 requires an argument"; outdir=$2; shift 2 ;;
        --output=*)  outdir=${1#*=}; shift ;;
        -q|--subject) mode=subject; shift ;;
        -Q|--quiet)  mode=quiet; shift ;;
        -h|--help)   usage; exit 0 ;;
        *)           usage >&2; die "unknown argument: $1" ;;
    esac
done

ask input  "Input file"       "$DEFAULT_INPUT"
ask outdir "Output directory" "$DEFAULT_OUTDIR"

# With -q or -Q, discard normal output from here on; stderr is left untouched.
# The real stdout is kept on descriptor 3 for the subject list.
exec 3>&1
if [[ $mode != normal ]]; then exec >/dev/null; fi

[[ -f $input && -r $input ]]  || die "cannot read input file: $input"
for cmd in sslscan xsltproc; do
    command -v "$cmd" >/dev/null || die "command not found: $cmd"
done
for xsl in certificates.xsl csv.xsl; do
    [[ -r $XSL_DIR/$xsl ]] || die "missing stylesheet: $XSL_DIR/$xsl"
done
mkdir -p -- "$outdir"

# Drop comment and blank lines before scanning.
targets=$(mktemp)
trap 'rm -f -- "$targets"' EXIT
grep -Ev '^[[:space:]]*(#|$)' "$input" >"$targets" || die "no targets in $input"

sslscan --targets="$targets" --xml="$outdir/output.xml"
xsltproc -o "$outdir/certificates.xml" "$XSL_DIR/certificates.xsl" "$outdir/output.xml"
xsltproc -o "$outdir/certificates.csv" "$XSL_DIR/csv.xsl" "$outdir/output.xml"

# -q: print the text of each <subject>, one per line.
if [[ $mode == subject ]]; then
    xsltproc - "$outdir/certificates.xml" >&3 <<'XSL'
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="text" encoding="UTF-8"/>
  <xsl:template match="/">
    <xsl:for-each select="//certificate/subject">
      <xsl:value-of select="."/>
      <xsl:text>&#10;</xsl:text>
    </xsl:for-each>
  </xsl:template>
</xsl:stylesheet>
XSL
fi
