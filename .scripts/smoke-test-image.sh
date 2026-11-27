#!/usr/bin/env bash
set -euo pipefail
mode=${1:?Pass webserver or webassembly.}
image=${2:?Pass a built local image.}
engine=${CONTAINER_ENGINE:-docker}
case "$mode" in
    webserver|webassembly) ;;
    *) echo "Unknown hosting model: $mode" >&2; exit 1 ;;
esac
container=$("$engine" run --detach --publish 127.0.0.1::8080 "$image")
trap '"$engine" rm --force "$container" >/dev/null' EXIT
address=$("$engine" port "$container" 8080/tcp)
base="http://$address"
page=$(curl --fail --silent --show-error --retry 20 --retry-all-errors --retry-delay 1 \
    --max-time 3 --retry-max-time 30 "$base/") || {
    "$engine" logs --tail 30 "$container" >&2
    exit 1
}
boot=$(grep -oE 'src="/?_framework/blazor\.web[^"]*\.js"' <<< "$page" | cut -d'"' -f2)
curl --fail --silent --show-error "$base/${boot#/}" >/dev/null
if [[ $mode == webserver ]]; then
    grep -Fq 'Blazor Server' <<< "$page"
else
    grep -Fq 'Blazor WebAssembly' <<< "$page"
    [[ $(curl --fail --silent --show-error "$base/deep/link") == "$page" ]]
    asset=$("$engine" exec "$container" sh -c 'for f in /usr/share/nginx/html/_framework/*.wasm; do basename "$f"; break; done')
    curl --fail --silent --show-error --head "$base/_framework/$asset" | grep -iq 'content-type: application/wasm'
    [[ $(curl --silent --output /dev/null --write-out '%{http_code}' "$base/_framework/missing.js") == 404 ]]
fi
assets="$base/_content/Cameek.W3CssJs.Bootstrap"
for file in css/bootstrap.min.css js/bootstrap.bundle.min.js css/bootstrap-icons.css css/fonts/bootstrap-icons.woff2; do
    curl --fail --silent --show-error "$assets/$file" >/dev/null
done
[[ $("$engine" exec "$container" id -u) != 0 ]]
echo "$mode image serves Blazor and the library assets as a non-root user."
